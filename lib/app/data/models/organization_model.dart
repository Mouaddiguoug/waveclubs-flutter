class OrganizationModel {
  final String? id;
  final String? name;
  final String? country;
  final String? city;
  final String? logo;
  final String? type;
  final List<dynamic>? images;

  OrganizationModel({
    this.id,
    this.name,
    this.country,
    this.city,
    this.logo,
    this.type,
    this.images,
  });

  factory OrganizationModel.fromJson(Map<String, dynamic> json) {
    return OrganizationModel(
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