import 'package:waveclubs_flutter/app/data/models/organization_model.dart';

class EquipmentModel {
  final String id;
  final String name;
  final String type;
  final String size;
  final int quantity;
  final int availableQuantity;
  final double pricePerHour;
  final double pricePerDay;
  final String createdAt;
  final List<String> images;
  final OrganizationModel organization;

  EquipmentModel({
    required this.id,
    required this.name,
    required this.type,
    required this.size,
    required this.quantity,
    required this.availableQuantity,
    required this.pricePerHour,
    required this.pricePerDay,
    required this.createdAt,
    required this.images,
    required this.organization,
  });

  factory EquipmentModel.fromJson(Map<String, dynamic> json) {
    return EquipmentModel(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      size: json['size'],
      quantity: json['quantity'],
      availableQuantity: json['availableQuantity'],
      pricePerHour: json['pricePerHour'],
      pricePerDay: json['pricePerDay'],
      createdAt: json['createdAt'],
      images: json['images']?.cast<String>() ?? <String>[],
      organization: json['organization'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'type': type,
    'size': size,
    'quantity': quantity,
    'availableQuantity': availableQuantity,
    'pricePerHour': pricePerHour,
    'pricePerDay': pricePerDay,
    'createdAt': createdAt,
    'images': images,
    'organization': organization,
  };


  bool get isAvailable => (availableQuantity) > 0;

  String get availabilityLabel =>
      isAvailable ? '$availableQuantity available' : 'Out of stock';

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