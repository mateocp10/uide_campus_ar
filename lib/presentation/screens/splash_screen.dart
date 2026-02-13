import 'package:flutter/material.dart';
import 'permission_handler.dart';
import 'permission_error_screen.dart';
import 'map_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    bool loc = await Permission.location.request().isGranted;
    bool cam = await Permission.camera.request().isGranted;

    if (!loc || !cam) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => PermissionErrorScreen(
                message:
                    'Necesitamos permisos de ubicación y cámara para continuar.')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => MapScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
