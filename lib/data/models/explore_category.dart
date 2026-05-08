class ExploreCategory {
  final String id;
  final String title;
  final String icon;
  final String color;

  ExploreCategory({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
  });

  factory ExploreCategory.fromJson(Map<String, dynamic> json) {
    return ExploreCategory(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      icon: json['icon'] ?? '',
      color: json['color'] ?? '#00D4AA',
    );
  }
}
