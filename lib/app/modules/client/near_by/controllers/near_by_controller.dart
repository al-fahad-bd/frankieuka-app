// Controller
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../data/models/near_by/artist_model.dart';

class NearByController extends GetxController {
  GoogleMapController? mapController;

  final artists = <Artist>[].obs;
   var markers = <Marker>{};
  final selectedArtistIndex = 0.obs;

  final initialPosition = const LatLng(36.7378, -119.7871); // Fresno, CA

  @override
  void onInit() {
    super.onInit();
    loadArtists();
  }

  void loadArtists() {
    // Sample data based on the map image
    artists.value = [
      Artist(
        id: '1',
        name: 'River Park Artist',
        location: 'River Park Shopping Center',
        position: const LatLng(36.7698, -119.7951),
        imageUrl: 'https://via.placeholder.com/150',
      ),
      Artist(
        id: '2',
        name: 'Kaiser Artist',
        location: 'Kaiser Permanente Fresno Medical Center',
        position: const LatLng(36.7578, -119.7751),
        imageUrl: 'https://via.placeholder.com/150',
      ),
      Artist(
        id: '3',
        name: 'Costco Artist',
        location: 'Costco Wholesale',
        position: const LatLng(36.7458, -119.7871),
        imageUrl: 'https://via.placeholder.com/150',
      ),
      Artist(
        id: '4',
        name: 'DeMillan Salon Artist',
        location: 'DeMillan Salon',
        position: const LatLng(36.7278, -119.7771),
        imageUrl: 'https://via.placeholder.com/150',
      ),
    ];

    createMarkers();
  }

  void createMarkers() {
    markers = artists.asMap().entries.map((entry) {
      final index = entry.key;
      final artist = entry.value;
      final isSelected = index == selectedArtistIndex.value;

      return Marker(
        markerId: MarkerId(artist.id),
        position: artist.position,
        onTap: () => onMarkerTapped(artist),
        icon: BitmapDescriptor.defaultMarkerWithHue(
          isSelected ? BitmapDescriptor.hueRed : BitmapDescriptor.hueBlue,
        ),
      );
    }).toSet();
  }

  void onMarkerTapped(Artist artist) {
    selectedArtistIndex.value = artists.indexOf(artist);
    createMarkers();
    animateToArtist(artist);
  }

  void onArtistCardTapped(int index) {
    selectedArtistIndex.value = index;
    createMarkers();
    animateToArtist(artists[index]);
  }

  void animateToArtist(Artist artist) {
    mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(artist.position, 14),
    );
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }
}
