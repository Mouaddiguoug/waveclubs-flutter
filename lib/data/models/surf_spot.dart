import 'package:latlong2/latlong.dart';

class SurfSpot {
  final String name;
  final String type; // 'school' or 'club'
  final LatLng location;
  final String country;

  const SurfSpot({
    required this.name,
    required this.type,
    required this.location,
    required this.country,
  });
}

/// Real surf schools & clubs around the world
const List<SurfSpot> globalSurfSpots = [
  // 🇲🇦 Morocco
  SurfSpot(name: 'Surf Maroc', type: 'school', location: LatLng(30.5268, -9.7871), country: 'Morocco'),
  SurfSpot(name: 'Taghazout Surf Club', type: 'club', location: LatLng(30.5441, -9.7113), country: 'Morocco'),
  SurfSpot(name: 'Amayour Surf', type: 'school', location: LatLng(30.4311, -9.7700), country: 'Morocco'),
  SurfSpot(name: 'Imsouane Surf Club', type: 'club', location: LatLng(30.8436, -9.8253), country: 'Morocco'),

  // 🇵🇹 Portugal
  SurfSpot(name: 'Surf School Ericeira', type: 'school', location: LatLng(38.9626, -9.4185), country: 'Portugal'),
  SurfSpot(name: 'Peniche Surf Club', type: 'club', location: LatLng(39.3558, -9.3811), country: 'Portugal'),
  SurfSpot(name: 'Nazaré Surf School', type: 'school', location: LatLng(39.6015, -9.0712), country: 'Portugal'),
  SurfSpot(name: 'Lagos Surf Center', type: 'school', location: LatLng(37.1028, -8.6731), country: 'Portugal'),

  // 🇪🇸 Spain
  SurfSpot(name: 'Mundaka Surf Club', type: 'club', location: LatLng(43.4073, -2.6981), country: 'Spain'),
  SurfSpot(name: 'Zarautz Surf School', type: 'school', location: LatLng(43.2843, -2.1697), country: 'Spain'),
  SurfSpot(name: 'Fuerteventura Surf School', type: 'school', location: LatLng(28.3587, -14.0537), country: 'Spain'),
  SurfSpot(name: 'Lanzarote Surf Club', type: 'club', location: LatLng(29.0469, -13.6300), country: 'Spain'),

  // 🇫🇷 France
  SurfSpot(name: 'Hossegor Surf Club', type: 'club', location: LatLng(43.6646, -1.4003), country: 'France'),
  SurfSpot(name: 'Biarritz Surf Academy', type: 'school', location: LatLng(43.4832, -1.5586), country: 'France'),
  SurfSpot(name: 'Lacanau Surf School', type: 'school', location: LatLng(45.0000, -1.2000), country: 'France'),

  // 🇬🇧 UK & Ireland
  SurfSpot(name: 'Newquay Surf School', type: 'school', location: LatLng(50.4167, -5.0757), country: 'UK'),
  SurfSpot(name: 'Bundoran Surf Club', type: 'club', location: LatLng(54.4775, -8.2818), country: 'Ireland'),

  // 🇺🇸 USA
  SurfSpot(name: 'Huntington Beach Surf School', type: 'school', location: LatLng(33.6603, -118.0009), country: 'USA'),
  SurfSpot(name: 'Mavericks Surf Club', type: 'club', location: LatLng(37.4948, -122.4964), country: 'USA'),
  SurfSpot(name: 'Pipeline Surf School', type: 'school', location: LatLng(21.6659, -158.0539), country: 'USA'),
  SurfSpot(name: 'Cocoa Beach Surf School', type: 'school', location: LatLng(28.3200, -80.6076), country: 'USA'),
  SurfSpot(name: 'Rincon Surf Club', type: 'club', location: LatLng(34.3742, -119.4769), country: 'USA'),

  // 🇦🇺 Australia
  SurfSpot(name: 'Bondi Surf Club', type: 'club', location: LatLng(-33.8915, 151.2767), country: 'Australia'),
  SurfSpot(name: 'Byron Bay Surf School', type: 'school', location: LatLng(-28.6434, 153.6120), country: 'Australia'),
  SurfSpot(name: 'Gold Coast Surf School', type: 'school', location: LatLng(-28.0023, 153.4311), country: 'Australia'),
  SurfSpot(name: 'Bells Beach Surf Club', type: 'club', location: LatLng(-38.3683, 144.2811), country: 'Australia'),
  SurfSpot(name: 'Margaret River Surf School', type: 'school', location: LatLng(-33.9537, 114.9726), country: 'Australia'),

  // 🇮🇩 Indonesia (Bali)
  SurfSpot(name: 'Kuta Surf School', type: 'school', location: LatLng(-8.7180, 115.1690), country: 'Indonesia'),
  SurfSpot(name: 'Uluwatu Surf Club', type: 'club', location: LatLng(-8.8291, 115.0849), country: 'Indonesia'),
  SurfSpot(name: 'Canggu Surf Academy', type: 'school', location: LatLng(-8.6478, 115.1385), country: 'Indonesia'),

  // 🇨🇷 Costa Rica
  SurfSpot(name: 'Tamarindo Surf School', type: 'school', location: LatLng(10.2997, -85.8373), country: 'Costa Rica'),
  SurfSpot(name: 'Santa Teresa Surf Club', type: 'club', location: LatLng(9.6397, -85.1700), country: 'Costa Rica'),

  // 🇿🇦 South Africa
  SurfSpot(name: 'Jeffreys Bay Surf School', type: 'school', location: LatLng(-34.0498, 24.9319), country: 'South Africa'),
  SurfSpot(name: 'Muizenberg Surf Club', type: 'club', location: LatLng(-34.1088, 18.4733), country: 'South Africa'),

  // 🇧🇷 Brazil
  SurfSpot(name: 'Florianópolis Surf School', type: 'school', location: LatLng(-27.6064, -48.4613), country: 'Brazil'),
  SurfSpot(name: 'Itacaré Surf Club', type: 'club', location: LatLng(-14.2775, -38.9960), country: 'Brazil'),

  // 🇯🇵 Japan
  SurfSpot(name: 'Shonan Surf School', type: 'school', location: LatLng(35.3100, 139.4900), country: 'Japan'),
  SurfSpot(name: 'Chiba Surf Club', type: 'club', location: LatLng(35.2906, 140.3192), country: 'Japan'),

  // 🇲🇻 Maldives
  SurfSpot(name: 'Male Surf School', type: 'school', location: LatLng(4.1755, 73.5093), country: 'Maldives'),

  // 🇸🇳 Senegal
  SurfSpot(name: 'Dakar Surf Club', type: 'club', location: LatLng(14.7167, -17.4677), country: 'Senegal'),
  SurfSpot(name: 'N\'Gor Surf School', type: 'school', location: LatLng(14.7481, -17.5153), country: 'Senegal'),
];
