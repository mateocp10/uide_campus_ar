import '../entities/contamination_point.dart';
import 'package:geolocator/geolocator.dart';

class GetNearestPoint {
  ContaminationPoint call(
      List<ContaminationPoint> points, Position userPosition) {
    points.sort((a, b) {
      double da = Geolocator.distanceBetween(
          userPosition.latitude, userPosition.longitude, a.latitude, a.longitude);
      double db = Geolocator.distanceBetween(
          userPosition.latitude, userPosition.longitude, b.latitude, b.longitude);
      return da.compareTo(db);
    });
    return points.first;
  }
}
