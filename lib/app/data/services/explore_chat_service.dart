import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../models/explore_chat_message.dart';
import '../../constants/api_constants.dart';

enum WsConnectionState {
  disconnected,
  connecting,
  authenticating,
  connected,
  error,
}

const _activityTools = {
  'search_activities',
  'filter_by_preferences',
  'get_recommendations',
  'check_social_sessions',
};

const _reconnectDelays = [2, 4, 8, 16, 30];

class ExploreChatService extends GetxService {
  final _box = GetStorage();

  final messages = <ExploreChatMessage>[].obs;
  final connectionState = WsConnectionState.disconnected.obs;
  final isTyping = false.obs;
  final conversationId = Rxn<String>();

  WebSocketChannel? _channel;
  StreamSubscription? _subscription;
  Timer? _pingTimer;
  bool _reconnectScheduled = false;
  int _reconnectAttempts = 0;

  @override
  void onInit() {
    super.onInit();
    connect();
  }

  Future<ExploreChatService> init() async {
    await connect();
    return this;
  }

  Future<String?> _refreshAccessToken() async {
    final refreshToken = _box.read<String>('refresh_token');
    if (refreshToken == null) return null;
    try {
      final dio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.BASE_URL,
          headers: {'Cookie': 'Authorization=$refreshToken'},
        ),
      );
      final response = await dio.post(ApiConstants.AUTH_REFRESH);
      if (response.statusCode == 200 && response.data != null) {
        final newToken = response.data['token'] as String?;
        if (newToken != null) {
          _box.write('custom_jwt_token', newToken);
          return newToken;
        }
      }
    } catch (_) {}
    return null;
  }

  Future<void> connect() async {
    if (connectionState.value == WsConnectionState.connected ||
        connectionState.value == WsConnectionState.connecting ||
        connectionState.value == WsConnectionState.authenticating) {
      return;
    }

    connectionState.value = WsConnectionState.connecting;

    // Always try to get a fresh token on reconnect attempts
    var token = _box.read<String>('custom_jwt_token');
    if (_reconnectAttempts > 0 || token == null) {
      token = await _refreshAccessToken() ?? token;
    }

    if (token == null) {
      connectionState.value = WsConnectionState.error;
      return;
    }

    final wsUrl = '${ApiConstants.WS_BASE_URL}${ApiConstants.EXPLORE_CHAT_WS}';
    try {
      _channel = WebSocketChannel.connect(Uri.parse(wsUrl));
      connectionState.value = WsConnectionState.authenticating;

      _subscription = _channel!.stream.listen(
        _onMessage,
        onError: _onError,
        onDone: _onDone,
        cancelOnError: false,
      );

      _send({'type': 'auth', 'token': token});
    } catch (e) {
      connectionState.value = WsConnectionState.error;
      _scheduleReconnect();
    }
  }

  void _startPingTimer() {
    _pingTimer?.cancel();
    // 20s interval keeps the connection alive under Elysia's 30s default idleTimeout
    _pingTimer = Timer.periodic(const Duration(seconds: 20), (_) {
      if (connectionState.value == WsConnectionState.connected) {
        _send({'type': 'ping'});
      }
    });
  }

  void _stopPingTimer() {
    _pingTimer?.cancel();
    _pingTimer = null;
  }

  void _onMessage(dynamic raw) {
    if (raw is! String) return;
    Map<String, dynamic> data;
    try {
      data = jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return;
    }

    final type = data['type'] as String?;

    switch (type) {
      case 'auth_ok':
        conversationId.value = data['conversationId'] as String?;
        connectionState.value = WsConnectionState.connected;
        _reconnectAttempts = 0;
        _startPingTimer();
        break;

      case 'auth_error':
        connectionState.value = WsConnectionState.error;
        _stopPingTimer();
        break;

      case 'pong':
        break;

      case 'text_delta':
        isTyping.value = true;
        final delta = data['text'] as String? ?? '';
        if (delta.isNotEmpty) _appendDelta(delta);
        break;

      case 'tool_start':
        isTyping.value = true;
        break;

      case 'tool_result':
        _processToolResult(data);
        break;

      case 'done':
        isTyping.value = false;
        _finalizeStreamingMessage();
        break;

      case 'error':
        isTyping.value = false;
        _finalizeStreamingMessage();
        final errorMsg = data['message'] as String?;
        Logger().e('WS backend error: $errorMsg');
        // Only add an error bubble if no assistant response was streamed yet
        if (messages.isEmpty || messages.last.role != ChatRole.assistant) {
          messages.add(ExploreChatMessage(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            role: ChatRole.assistant,
            text: "Sorry, something went wrong. Please try again.",
            timestamp: DateTime.now(),
          ));
          messages.refresh();
        }
        break;
    }
  }

  void _appendDelta(String delta) {
    final msgs = messages;
    if (msgs.isNotEmpty &&
        msgs.last.role == ChatRole.assistant &&
        msgs.last.isStreaming) {
      final last = msgs.last;
      msgs[msgs.length - 1] = last.copyWith(text: last.text + delta);
    } else {
      msgs.add(
        ExploreChatMessage(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          role: ChatRole.assistant,
          text: delta,
          timestamp: DateTime.now(),
          isStreaming: true,
        ),
      );
    }
    messages.refresh();
  }

  void _processToolResult(Map<String, dynamic> data) {
    final toolName = data['tool'] as String? ?? '';
    if (!_activityTools.contains(toolName)) return;

    final result = data['result'];
    if (result == null) return;

    List<dynamic> items = [];
    if (result is List) {
      items = result;
    } else if (result is Map && result.containsKey('data')) {
      items = (result['data'] as List?) ?? [];
    }

    final cards = items
        .whereType<Map<String, dynamic>>()
        .map((item) => ActivityCard.fromJson(item))
        .where((c) => c.id.isNotEmpty)
        .toList();

    if (cards.isEmpty) return;

    final msgs = messages;
    if (msgs.isNotEmpty && msgs.last.isStreaming) {
      final last = msgs.last;
      msgs[msgs.length - 1] = last.copyWith(cards: [...last.cards, ...cards]);
    } else {
      msgs.add(
        ExploreChatMessage(
          id: '${DateTime.now().millisecondsSinceEpoch}_cards',
          role: ChatRole.assistant,
          text: '',
          cards: cards,
          timestamp: DateTime.now(),
          isStreaming: true,
        ),
      );
    }
    messages.refresh();
  }

  void _finalizeStreamingMessage() {
    final msgs = messages;
    if (msgs.isNotEmpty && msgs.last.isStreaming) {
      msgs[msgs.length - 1] = msgs.last.copyWith(isStreaming: false);
      messages.refresh();
    }
  }

  void sendMessage(String text) {
    Logger().i(connectionState.value);
    if (connectionState.value != WsConnectionState.connected) return;
    messages.add(
      ExploreChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        role: ChatRole.user,
        text: text,
        timestamp: DateTime.now(),
      ),
    );
    messages.refresh();
    _send({'type': 'message', 'text': text});
  }

  void clearConversation() {
    messages.clear();
    conversationId.value = null;
    disconnect();
    connect();
  }

  void _send(Map<String, dynamic> obj) {
    _channel?.sink.add(jsonEncode(obj));
  }

  void _onError(Object error) {
    Logger().e('WS error: $error');
    connectionState.value = WsConnectionState.error;
    _scheduleReconnect();
  }

  void _onDone() {
    Logger().w('WS closed (state was ${connectionState.value})');
    if (connectionState.value != WsConnectionState.error) {
      connectionState.value = WsConnectionState.disconnected;
    }
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    if (_reconnectScheduled || _reconnectAttempts >= _reconnectDelays.length)
      return;
    _reconnectScheduled = true;
    final delay = Duration(seconds: _reconnectDelays[_reconnectAttempts]);
    Future.delayed(delay, () {
      _reconnectScheduled = false;
      _reconnectAttempts++;
      connect();
    });
  }

  void disconnect() {
    _stopPingTimer();
    _subscription?.cancel();
    _channel?.sink.close();
    _channel = null;
    connectionState.value = WsConnectionState.disconnected;
  }

  @override
  void onClose() {
    disconnect();
    super.onClose();
  }
}
