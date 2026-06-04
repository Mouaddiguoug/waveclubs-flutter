import 'package:waveclubs_flutter/app/data/models/organization_model.dart';

class SurfPackageModel {
  final String id;
  final String name;
  final String description;
  final int durationDays;
  final double price;
  final int capacity;
  final int bookedCount;
  final List<String> images;
  final String createdAt;
  final OrganizationModel organization;

  SurfPackageModel({
    required this.id,
    required this.name,
    required this.description,
    required this.durationDays,
    required this.price,
    required this.capacity,
    required this.bookedCount,
    required this.images,
    required this.createdAt,
    required this.organization,
  });

  factory SurfPackageModel.fromJson(Map<String, dynamic> json) {
    return SurfPackageModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      durationDays: json['durationDays'],
      price: json['price'],
      capacity: json['capacity'],
      bookedCount: json['bookedCount'],
      images: json['images']?.cast<String>() ?? <String>[],
      createdAt: json['createdAt'],
      organization: OrganizationModel.fromJson(json['organization']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'durationDays': durationDays,
    'price': price,
    'capacity': capacity,
    'bookedCount': bookedCount,
    'images': images,
    'createdAt': createdAt,
    'organization': organization,
  };


  int get spotsAvailable => (capacity) - (bookedCount ?? 0);
  double get fillPercent =>
      capacity > 0 ? (bookedCount) / capacity : 0;

  String get orgName => organization.name ?? '';
  String get orgCity => organization.city ?? '';
  String get orgCountry => organization.country ?? '';
  List<String> get orgImages =>
      (organization.images)?.map((e) => e.toString()).toList() ?? [];

  String get heroImage {
    if (images.isNotEmpty) return images.first;
    if (orgImages.isNotEmpty) return orgImages.first;
    return 'https://images.unsplash.com/photo-1502680390469-be75c86b636f?q=80&w=2940&auto=format&fit=crop';
  }
}