

import 'package:waveclubs_flutter/app/data/models/session.dart';

class LessonVariant {
  final String? id;
  final String? name;
  final String? level;
  final double? price;
  final String? grouping;
  final int? capacity;
  final int? bookedCount;
  final String? createdAt;

  LessonVariant({
    this.id,
    this.name,
    this.level,
    this.price,
    this.grouping,
    this.capacity,
    this.bookedCount,
    this.createdAt,
  });

  factory LessonVariant.fromJson(Map<String, dynamic> json) {
    return LessonVariant(
      id: json['id']?.toString(),
      name: json['name'],
      level: json['level'],
      price: (json['price'] is num) ? (json['price'] as num).toDouble() : null,
      grouping: json['grouping'],
      capacity: json['capacity'],
      bookedCount: json['bookedCount'],
      createdAt: json['createdAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'level': level,
      'price': price,
      'grouping': grouping,
      'capacity': capacity,
      'bookedCount': bookedCount,
      'createdAt': createdAt,
    };
  }

  /// Available spots remaining
  int get spotsAvailable => (capacity ?? 0) - (bookedCount ?? 0);
}

class Lesson {
  final String? id;
  final String? name;
  final String? description;
  final String? level;
  final String? instructorName;
  final String? instructorId;
  final double? price;
  final int? capacity;
  final int? bookedCount;
  final int? durationHours;
  final int? durationDays;
  final String? startTime;
  final String? startDate;
  final String? createdAt;
  final List<String>? images;
  final List<String>? groupingOptions;
  final List<String>? levelOptions;
  final List<LessonVariant>? variants;
  final Organization? organization;

  Lesson({
    this.id,
    this.name,
    this.description,
    this.level,
    this.instructorName,
    this.instructorId,
    this.price,
    this.capacity,
    this.bookedCount,
    this.durationHours,
    this.durationDays,
    this.startTime,
    this.startDate,
    this.createdAt,
    this.images,
    this.groupingOptions,
    this.levelOptions,
    this.variants,
    this.organization,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id']?.toString(),
      name: json['name'],
      description: json['description'],
      level: json['level'],
      instructorName: json['instructorName'],
      instructorId: json['instructorId'],
      price: (json['price'] is num) ? (json['price'] as num).toDouble() : null,
      capacity: json['capacity'],
      bookedCount: json['bookedCount'],
      durationHours: json['durationHours'],
      durationDays: json['durationDays'],
      startTime: json['startTime'],
      startDate: json['startDate'],
      createdAt: json['createdAt'],
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      groupingOptions: (json['groupingOptions'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      levelOptions: (json['levelOptions'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      variants: (json['variants'] as List<dynamic>?)
          ?.map((v) => LessonVariant.fromJson(Map<String, dynamic>.from(v)))
          .toList(),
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
      'name': name,
      'description': description,
      'level': level,
      'instructorName': instructorName,
      'instructorId': instructorId,
      'price': price,
      'capacity': capacity,
      'bookedCount': bookedCount,
      'durationHours': durationHours,
      'durationDays': durationDays,
      'startTime': startTime,
      'startDate': startDate,
      'createdAt': createdAt,
      'images': images,
      'groupingOptions': groupingOptions,
      'levelOptions': levelOptions,
      'variants': variants?.map((v) => v.toJson()).toList(),
      'organization': organization?.toJson(),
    };
  }

  /// Available spots remaining
  int get spotsAvailable => (capacity ?? 0) - (bookedCount ?? 0);

  /// Lowest variant price
  double? get lowestVariantPrice {
    if (variants == null || variants!.isEmpty) return price;
    final prices = variants!
        .where((v) => v.price != null && v.price! > 0)
        .map((v) => v.price!);
    return prices.isEmpty ? price : prices.reduce((a, b) => a < b ? a : b);
  }
}
