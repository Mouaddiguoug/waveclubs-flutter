class WaveUser {
  String? id;
  String? name;
  String? email;
  String? userName;
  String? role;
  String? avatar;
  String? phone;
  String? skillLevel;
  double? waveMin;
  double? waveMax;
  double? windTolerance;
  bool? confirmed;
  bool? verified;
  bool? desactivated;
  String? subscriptionStatus;
  String? stripeSubscriptionId;
  String? createdAt;

  WaveUser({
    this.id,
    this.name,
    this.email,
    this.userName,
    this.role,
    this.avatar,
    this.phone,
    this.skillLevel,
    this.waveMin,
    this.waveMax,
    this.windTolerance,
    this.confirmed,
    this.verified,
    this.desactivated,
    this.subscriptionStatus,
    this.stripeSubscriptionId,
    this.createdAt,
  });

  WaveUser.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    userName = json['userName'];
    role = json['role'];
    avatar = json['avatar'];
    phone = json['phone'];
    skillLevel = json['skillLevel'];
    waveMin = (json['waveMin'] as num?)?.toDouble();
    waveMax = (json['waveMax'] as num?)?.toDouble();
    windTolerance = (json['windTolerance'] as num?)?.toDouble();
    confirmed = json['confirmed'];
    verified = json['verified'];
    desactivated = json['desactivated'];
    subscriptionStatus = json['subscriptionStatus'];
    stripeSubscriptionId = json['stripeSubscriptionId'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'userName': userName,
      'role': role,
      'avatar': avatar,
      'phone': phone,
      'skillLevel': skillLevel,
      'waveMin': waveMin,
      'waveMax': waveMax,
      'windTolerance': windTolerance,
      'confirmed': confirmed,
      'verified': verified,
      'desactivated': desactivated,
      'subscriptionStatus': subscriptionStatus,
      'stripeSubscriptionId': stripeSubscriptionId,
      'createdAt': createdAt,
    };
  }
}
