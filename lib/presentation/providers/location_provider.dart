import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class LocationProvider extends ChangeNotifier {
  Position? currentPosition;

  Future<void> updatePosition() async {
    currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    notifyListeners();
  }

  double distanceTo(double lat, double lng) {
    if (currentPosition == null) return double.infinity;
    return Geolocator.distanceBetween(
        currentPosition!.latitude, currentPosition!.longitude, lat, lng);
  }
}
