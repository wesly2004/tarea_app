import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/area.dart';

class MapAreasScreen extends StatefulWidget {
  final List<Area> areas;
  const MapAreasScreen({required this.areas, super.key});
  @override
  State<MapAreasScreen> createState() => _MapAreasScreenState();
}

class _MapAreasScreenState extends State<MapAreasScreen> {
  late GoogleMapController mapController;

  @override
  Widget build(BuildContext context) {
    final markers = widget.areas.map((a) => Marker(
      markerId: MarkerId(a.id.toString()),
      position: LatLng(a.lat, a.lng),
      infoWindow: InfoWindow(title: a.nombre, snippet: a.categoria),
    )).toSet();

    return Scaffold(
      appBar: AppBar(title: const Text('Mapa de Áreas')),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(target: LatLng(18.7357, -70.1627), zoom: 7),
        markers: markers,
        onMapCreated: (c) => mapController = c,
      ),
    );
  }
}
