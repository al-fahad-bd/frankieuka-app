import 'package:google_maps_flutter/google_maps_flutter.dart';

class Artist {
  final String id;
  final String name;
  final String location;
  final LatLng position;
  final String? imageUrl;

  Artist({
    required this.id,
    required this.name,
    required this.location,
    required this.position,
    this.imageUrl,
  });
}