import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'presentation/providers/location_provider.dart';
import 'presentation/screens/permission_error_screen.dart';
import 'presentation/screens/map_screen.dart';

void main() {
  runApp(const UideApp());
}

class UideApp extends StatelessWidget {
  const UideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LocationProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Operación Campus UIDE',
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Colors.black,
          primaryColor: Colors.greenAccent,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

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
    final locStatus = await Permission.location.status;
    final camStatus = await Permission.camera.status;

    if (!locStatus.isGranted || !camStatus.isGranted) {
      final result = await [Permission.location, Permission.camera].request();
      if (!result.values.every((status) => status.isGranted)) {
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (_) => const PermissionErrorScreen(
                    message:
                        'Necesitamos permisos de ubicación y cámara para continuar.')));
        return;
      }
    }

    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => MapScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
