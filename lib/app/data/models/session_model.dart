

import 'organization_model.dart';

class SessionModel {
  final String id;
  final String instructorName;
  final String date;
  final String createdAt;
  final double? price;
  final String startTime;
  final String endTime;
  final int bookedCount;
  final int capacity;
  final String status;
  final OrganizationModel? organization;

  SessionModel({
    required this.id,
    required this.instructorName,
    required this.date,
    required this.createdAt,
    required this.price,
    required this.startTime,
    required this.endTime,
    required this.bookedCount,
    required this.capacity,
    required this.status,
    required this.organization,
  });

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    return SessionModel(
      id: json['id'],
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
          ? OrganizationModel.fromJson(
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
