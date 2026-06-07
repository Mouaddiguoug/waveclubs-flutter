import 'package:logger/logger.dart';

class RecommendationItem {
  final String type; // 'course', 'session', 'course_template', etc.
  final int matchScore;
  final RecommendationItemData data;

  RecommendationItem({
    required this.type,
    required this.matchScore,
    required this.data,
  });

  factory RecommendationItem.fromJson(Map<String, dynamic> json) {
    return RecommendationItem(
      type: json['type'] ?? 'unknown',
      matchScore: json['matchScore'] ?? 0,
      data: RecommendationItemData.fromJson(json["data"])//_deepConvert(json['data'] ?? {}),
    );
  }

}





class RecommendationItemData {
  List<Variants>? variants;
  Organization? organization;
  int? durationDays;
  int? durationHours;
  String? createdAt;
  List<String>? images;
  List<String>? groupingOptions;
  String? level;
  int? price;
  String? name;
  String? description;
  String? id;
  String? startDate;
  String? startTime;
  String? endTime;
  String? date;
  List<Map<String,String>>? levelOptions;
  int? capacity;

  RecommendationItemData(
      {this.variants,
        this.organization,
        this.durationDays,
        this.durationHours,
        this.createdAt,
        this.images,
        this.groupingOptions,
        this.level,
        this.price,
        this.name,
        this.description,
        this.id,
        this.startDate,
        this.startTime,
        this.endTime,
        this.date,
        this.levelOptions,
        this.capacity});

  RecommendationItemData.fromJson(Map<String, dynamic> json) {
    if (json['variants'] != null) {
      variants = <Variants>[];
      json['variants'].forEach((v) {
        variants!.add(Variants.fromJson(v));
      });
    }
    organization = json['organization'] != null
        ? Organization.fromJson(json['organization'])
        : null;
    date = json['date'];
    startDate = json['startDate'];
    endTime = json['endTime'];
    startTime = json['startTime'];
    durationHours = json['durationHours'];
    createdAt = json['createdAt'];
    if (json['images'] != null) {
      images = <String>[];
      json['images'].forEach((v) {
        images!.add(v);
      });
    }
    groupingOptions = json['groupingOptions'].cast<String>();
    level = json['level'];
    price = json['price'];
    name = json['name'];
    description = json['description'];
    id = json['id'];
    if (json['levelOptions'] != null) {
      levelOptions = <Map<String,String>>[];
      json['levelOptions'].forEach((v) {
        levelOptions!.add(v);
      });
    }
    capacity = json['capacity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (variants != null) {
      data['variants'] = variants!.map((v) => v.toJson()).toList();
    }
    if (organization != null) {
      data['organization'] = organization!.toJson();
    }
    data['durationDays'] = durationDays;
    data['durationHours'] = durationHours;
    data['createdAt'] = createdAt;
    if (images != null) {
      data['images'] = images;
    }
    data['groupingOptions'] = groupingOptions;
    data['level'] = level;
    data['price'] = price;
    data['name'] = name;
    data['description'] = description;
    data['id'] = id;
    if (levelOptions != null) {
      data['levelOptions'] = levelOptions;
    }
    data['capacity'] = capacity;
    return data;
  }
}

class Variants {
  String? level;
  int? price;
  String? name;
  String? id;
  BookedCount? bookedCount;
  String? grouping;
  int? capacity;

  Variants(
      {this.level,
        this.price,
        this.name,
        this.id,
        this.bookedCount,
        this.grouping,
        this.capacity});

  Variants.fromJson(Map<String, dynamic> json) {
    level = json['level'];
    price = json['price'];
    name = json['name'];
    id = json['id'];
    bookedCount = json['bookedCount'] != null
        ? BookedCount.fromJson(json['bookedCount'])
        : null;
    grouping = json['grouping'];
    capacity = json['capacity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['level'] = level;
    data['price'] = price;
    data['name'] = name;
    data['id'] = id;
    if (bookedCount != null) {
      data['bookedCount'] = bookedCount!.toJson();
    }
    data['grouping'] = grouping;
    data['capacity'] = capacity;
    return data;
  }
}

class BookedCount {
  int? low;
  int? high;

  BookedCount({this.low, this.high});

  BookedCount.fromJson(Map<String, dynamic> json) {
    low = json['low'];
    high = json['high'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['low'] = low;
    data['high'] = high;
    return data;
  }
}

class Organization {
  String? country;
  List<String>? images;
  String? city;
  String? name;
  String? logo;
  String? id;
  String? type;

  Organization(
      {this.country,
        this.images,
        this.city,
        this.name,
        this.logo,
        this.id,
        this.type});

  Organization.fromJson(Map<String, dynamic> json) {
    country = json['country'];
    images = json['images'].cast<String>();
    city = json['city'];
    name = json['name'];
    logo = json['logo'];
    id = json['id'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['country'] = country;
    data['images'] = images;
    data['city'] = city;
    data['name'] = name;
    data['logo'] = logo;
    data['id'] = id;
    data['type'] = type;
    return data;
  }
}
