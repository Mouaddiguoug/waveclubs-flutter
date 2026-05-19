import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../data/models/explore_chat_message.dart';
import '../../../data/services/explore_chat_service.dart';

class ExploreChatController extends GetxController {
  final ExploreChatService _chatService = Get.find<ExploreChatService>();

  final textController = TextEditingController();
  final scrollController = ScrollController();
  final inputText = ''.obs;

  final isChatMode = true.obs;

  List<ExploreChatMessage> get messages => _chatService.messages;
  WsConnectionState get connectionState => _chatService.connectionState.value;
  bool get isTyping => _chatService.isTyping.value;

  final quickSuggestions = const [
    'Surf at sunset',
    'Something chill nearby',
    'Activities under 300 MAD',
    'Beginner surf lesson',
    'Group session this weekend',
  ];

  bool get showQuickSuggestions =>
      _chatService.messages.isEmpty && !_chatService.isTyping.value;

  @override
  void onInit() {
    super.onInit();
    ever(_chatService.messages, (_) => _scrollToBottom());
    textController.addListener(() => inputText.value = textController.text);
  }

  void sendMessage() {
    final text = textController.text.trim();
    if (text.isEmpty) return;
    textController.clear();
    _chatService.sendMessage(text);
  }

  void sendQuickSuggestion(String suggestion) {
    _chatService.sendMessage(suggestion);
  }

  void clearConversation() {
    _chatService.clearConversation();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void onClose() {
    textController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
