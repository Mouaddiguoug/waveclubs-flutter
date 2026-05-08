class Organization {
  final String? id;
  final String? name;
  final String? country;
  final String? city;
  final String? logo;
  final String? type;
  final List<dynamic>? images;

  Organization({
    this.id,
    this.name,
    this.country,
    this.city,
    this.logo,
    this.type,
    this.images,
  });

  factory Organization.fromJson(Map<String, dynamic> json) {
    return Organization(
      id: json['id']?.toString(),
      name: json['name'],
      country: json['country'],
      city: json['city'],
      logo: json['logo'],
      images: json['images'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'country': country,
      'city': city,
      'logo': logo,
      'images': images,
      'type': type,
    };
  }
}

class Session {
  final String? id;
  final String? instructorName;
  final String? date;
  final String? createdAt;
  final double? price;
  final String? startTime;
  final String? endTime;
  final int? bookedCount;
  final int? capacity;
  final String? status;
  final Organization? organization;

  Session({
    this.id,
    this.instructorName,
    this.date,
    this.createdAt,
    this.price,
    this.startTime,
    this.endTime,
    this.bookedCount,
    this.capacity,
    this.status,
    this.organization,
  });

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      id: json['id']?.toString(),
      instructorName: json['instructorName'],
      date: json['date'],
      createdAt: json['createdAt'],
      price: (json['price'] is num) ? (json['price'] as num).toDouble() : null,
      startTime: json['startTime'],
      endTime: json['endTime'],
      bookedCount: json['bookedCount'],
      capacity: json['capacity'],
      status: json['status'],
      organization: json['organization'] != null
          ? Organization.fromJson(
              Map<String, dynamic>.from(json['organization']),
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'instructorName': instructorName,
      'date': date,
      'createdAt': createdAt,
      'price': price,
      'startTime': startTime,
      'endTime': endTime,
      'bookedCount': bookedCount,
      'capacity': capacity,
      'status': status,
      'organization': organization?.toJson(),
    };
  }

  /// Available spots remaining
  int get spotsAvailable => (capacity ?? 0) - (bookedCount ?? 0);

  /// Formatted time range e.g. "23:14 - 01:30"
  String get timeRange => '${startTime ?? '--:--'} - ${endTime ?? '--:--'}';
}
