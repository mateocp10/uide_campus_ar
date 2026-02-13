import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import '../../domain/entities/contamination_point.dart';
import 'ar_screen.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'dart:typed_data';

class CameraScreen extends StatefulWidget {
  final ContaminationPoint target;
  const CameraScreen({super.key, required this.target});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  Interpreter? _interpreter;

  @override
  void initState() {
    super.initState();
    _initCamera();
    _loadModel();
  }

  Future<void> _initCamera() async {
    final cameras = await availableCameras();
    _controller = CameraController(cameras.first, ResolutionPreset.medium);
    await _controller!.initialize();
    setState(() {});
  }

  Future<void> _loadModel() async {
    _interpreter =
        await Interpreter.fromAsset('assets/models/tflite_model.tflite');
  }

  void _processFrame() async {
    // Aquí procesarías la imagen con _interpreter y si confidence > 0.8
    final detected = true; // Simulación
    if (detected) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => ARScreen()));
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _interpreter?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null || !_controller!.value.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: Stack(
        children: [
          CameraPreview(_controller!),
          Positioned(
            bottom: 50,
            left: MediaQuery.of(context).size.width / 2 - 40,
            child: FloatingActionButton(
              onPressed: _processFrame,
              child: const Icon(Icons.check),
            ),
          )
        ],
      ),
    );
  }
}
