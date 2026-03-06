import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapViewScreen extends StatefulWidget {
  const MapViewScreen({super.key});

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

class _MapViewScreenState extends State<MapViewScreen> {
  // Center of Kigali
  static const LatLng _kigaliCenter = LatLng(-1.9441, 30.0619);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kigali Services Map')),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: _kigaliCenter,
          zoom: 13.0,
        ),
        markers: {
          const Marker(
            markerId: MarkerId('kigali_center'),
            position: _kigaliCenter,
            infoWindow: InfoWindow(title: 'Kigali City Center'),
          ),
        },
      ),
    );
  }
}