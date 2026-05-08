// Onboarding Data Model
class Onboarding {
  double? lat;
  double? lng;
  String? skillLevel;
  double? waveMin;
  double? waveMax;
  double? windTolerance;

  Onboarding({
    this.lat,
    this.lng,
    this.skillLevel,
    this.waveMin,
    this.waveMax,
    this.windTolerance,
  });

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
      'skillLevel': skillLevel,
      'waveMin': waveMin,
      'waveMax': waveMax,
      'windTolerance': windTolerance,
    };
  }

  factory Onboarding.fromJson(Map<String, dynamic> json) {
    return Onboarding(
      lat: json['lat'],
      lng: json['lng'],
      skillLevel: json['skillLevel'],
      waveMin: json['waveMin'],
      waveMax: json['waveMax'],
      windTolerance: json['windTolerance'],
    );
  }
}
