enum ChatRole { user, assistant }

class ActivityCard {
  final String id;
  final String type; // 'session' | 'course'
  final String title;
  final String? date;
  final String? startTime;
  final double? price;
  final String? location;
  final String? orgName;
  final String? imageUrl;
  final int? spotsAvailable;
  final String? level;

  const ActivityCard({
    required this.id,
    required this.type,
    required this.title,
    this.date,
    this.startTime,
    this.price,
    this.location,
    this.orgName,
    this.imageUrl,
    this.spotsAvailable,
    this.level,
  });

  factory ActivityCard.fromJson(Map<String, dynamic> json) {
    double? parsePrice(dynamic v) {
      if (v == null) return null;
      if (v is double) return v;
      if (v is int) return v.toDouble();
      if (v is String) return double.tryParse(v);
      return null;
    }

    int? parseSpots(dynamic v) {
      if (v == null) return null;
      if (v is int) return v;
      if (v is double) return v.toInt();
      if (v is String) return int.tryParse(v);
      return null;
    }

    return ActivityCard(
      id: json['id']?.toString() ?? '',
      type: json['type']?.toString() ?? 'session',
      title: json['title']?.toString() ?? json['name']?.toString() ?? 'Activity',
      date: json['date']?.toString(),
      startTime: json['startTime']?.toString(),
      price: parsePrice(json['price']),
      location: json['location']?.toString(),
      orgName: json['orgName']?.toString(),
      imageUrl: json['imageUrl']?.toString(),
      spotsAvailable: parseSpots(json['spotsAvailable']),
      level: json['level']?.toString(),
    );
  }
}

class ExploreChatMessage {
  final String id;
  final ChatRole role;
  final String text;
  final List<ActivityCard> cards;
  final DateTime timestamp;
  final bool isStreaming;

  const ExploreChatMessage({
    required this.id,
    required this.role,
    required this.text,
    this.cards = const [],
    required this.timestamp,
    this.isStreaming = false,
  });

  ExploreChatMessage copyWith({
    String? text,
    bool? isStreaming,
    List<ActivityCard>? cards,
  }) {
    return ExploreChatMessage(
      id: id,
      role: role,
      text: text ?? this.text,
      cards: cards ?? this.cards,
      timestamp: timestamp,
      isStreaming: isStreaming ?? this.isStreaming,
    );
  }
}
