import 'package:flutter/material.dart';

class ProximityIndicator extends StatelessWidget {
  final double distance; // metros
  const ProximityIndicator({super.key, required this.distance});

  @override
  Widget build(BuildContext context) {
    double radius = 100;
    double opacity = distance < 5 ? 1.0 : 0.3;
    Color color = distance < 5 ? Colors.green : Colors.redAccent;

    return Center(
      child: AnimatedContainer(
        duration: Duration(milliseconds: (1000 ~/ (distance + 1)).toInt()),
        width: radius,
        height: radius,
        decoration: BoxDecoration(
          color: color.withOpacity(opacity),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
