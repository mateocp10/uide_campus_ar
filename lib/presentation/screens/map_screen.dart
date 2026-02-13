import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/contamination_point.dart';
import '../providers/location_provider.dart';
import 'camera_screen.dart';
import 'ar_screen.dart';

class MapScreen extends StatefulWidget {
  MapScreen({super.key});

  final LatLng target = const LatLng(-4.0077, -79.2048); // ejemplo

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 1))
          ..repeat(reverse: true);
    _startLocationUpdates();
  }

  void _startLocationUpdates() {
    final locationProvider =
        Provider.of<LocationProvider>(context, listen: false);
    locationProvider.updatePosition();
    // Puedes usar Timer.periodic para actualizar con frecuencia dinámica según distancia
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locationProvider = Provider.of<LocationProvider>(context);
    final distance = locationProvider.distanceTo(
        widget.target.latitude, widget.target.longitude);

    final isNear = distance < 5.0;

    return Scaffold(
      appBar: AppBar(title: const Text("Operación Campus UIDE")),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition:
                CameraPosition(target: widget.target, zoom: 17),
            markers: {
              Marker(
                  markerId: const MarkerId('crisis'),
                  position: widget.target,
                  infoWindow: const InfoWindow(title: 'Zona de crisis'))
            },
          ),
          Positioned(
            bottom: 50,
            left: MediaQuery.of(context).size.width / 2 - 40,
            child: isNear
                ? FloatingActionButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => CameraScreen(
                                  target: ContaminationPoint(
                                      latitude: widget.target.latitude,
                                      longitude: widget.target.longitude))));
                    },
                    child: const Icon(Icons.camera_alt),
                  )
                : ScaleTransition(
                    scale: Tween(begin: 0.8, end: 1.2)
                        .animate(_animationController),
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor:
                          distance < 20 ? Colors.yellow : Colors.red,
                      child: Text('${distance.toInt()} m'),
                    ),
                  ),
          )
        ],
      ),
    );
  }
}
