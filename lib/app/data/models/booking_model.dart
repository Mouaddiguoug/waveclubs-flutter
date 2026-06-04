/// Matches the real API shape:
/// {
///   "booking": { id, type, status, totalPrice, paymentStatus, createdAt },
///   "session": { id, date, startTime, endTime, status },
///   "spot":    { id, name, type },
///   "club":    { id, name }
/// }

class BookingMeta {
  final String id;
  final String? type;
  final String? status;
  final double? totalPrice;
  final String? paymentStatus;
  final String? createdAt;

  const BookingMeta({
    required this.id,
    this.type,
    this.status,
    this.totalPrice,
    this.paymentStatus,
    this.createdAt,
  });

  factory BookingMeta.fromJson(Map<String, dynamic> j) => BookingMeta(
    id: j['id']?.toString() ?? '',
    type: j['type'],
    status: j['status'],
    totalPrice: (j['totalPrice'] is num)
        ? (j['totalPrice'] as num).toDouble()
        : null,
    paymentStatus: j['paymentStatus'],
    createdAt: j['createdAt'],
  );
}

class BookingSession {
  final String? id;
  final String? date;
  final String? startTime;
  final String? endTime;
  final String? status;

  const BookingSession({
    this.id,
    this.date,
    this.startTime,
    this.endTime,
    this.status,
  });

  factory BookingSession.fromJson(Map<String, dynamic> j) => BookingSession(
    id: j['id']?.toString(),
    date: j['date'],
    startTime: j['startTime'],
    endTime: j['endTime'],
    status: j['status'],
  );

  String get timeRange {
    final s = startTime ?? '';
    final e = endTime ?? '';
    if (s.isNotEmpty && e.isNotEmpty) return '$s - $e';
    return s;
  }
}

class BookingSpot {
  final String? id;
  final String? name;
  final String? type;

  const BookingSpot({this.id, this.name, this.type});

  factory BookingSpot.fromJson(Map<String, dynamic> j) => BookingSpot(
    id: j['id']?.toString(),
    name: j['name'],
    type: j['type'],
  );
}

class BookingClub {
  final String? id;
  final String? name;
  final String? logo;
  final List<String>? images;

  const BookingClub({this.id, this.name, this.logo, this.images});

  factory BookingClub.fromJson(Map<String, dynamic> j) => BookingClub(
    id: j['id']?.toString(),
    name: j['name'],
    logo: j['logo'],
    images: (j['images'] as List?)?.map((e) => e.toString()).toList(),
  );
}

class BookingModel {
  final BookingMeta meta;
  final BookingSession? session;
  final BookingSpot? spot;
  final BookingClub? club;

  const BookingModel({
    required this.meta,
    this.session,
    this.spot,
    this.club,
  });

  factory BookingModel.fromJson(Map<String, dynamic> j) => BookingModel(
    meta: BookingMeta.fromJson(
      Map<String, dynamic>.from(j['booking'] ?? {}),
    ),
    session: j['session'] != null
        ? BookingSession.fromJson(Map<String, dynamic>.from(j['session']))
        : null,
    spot: j['spot'] != null
        ? BookingSpot.fromJson(Map<String, dynamic>.from(j['spot']))
        : null,
    club: j['club'] != null
        ? BookingClub.fromJson(Map<String, dynamic>.from(j['club']))
        : null,
  );

  // ── Convenience getters ──────────────────────────────────────

  String get id => meta.id;
  String? get status => meta.status;
  String? get type => meta.type;
  double? get totalPrice => meta.totalPrice;
  String? get paymentStatus => meta.paymentStatus;
  String? get createdAt => meta.createdAt;

  bool get isUpcoming {
    final dateStr = session?.date;
    if (dateStr == null || dateStr.isEmpty) return false;
    try {
      return DateTime.parse(dateStr).isAfter(DateTime.now());
    } catch (_) {
      return false;
    }
  }

  bool get isPast => !isUpcoming;

  String get formattedSessionDate {
    final dateStr = session?.date ?? '';
    if (dateStr.isEmpty) return '';
    try {
      final d = DateTime.parse(dateStr);
      const months = [
        '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      final dayName = days[d.weekday - 1];
      return '$dayName, ${months[d.month]} ${d.day} · ${d.year}';
    } catch (_) {
      return dateStr;
    }
  }

  String get imageUrl {
    final imgs = club?.images;
    if (imgs != null && imgs.isNotEmpty) return imgs.first;
    return 'https://images.unsplash.com/photo-1502680390469-be75c86b636f'
        '?q=80&w=2940&auto=format&fit=crop';
  }
}