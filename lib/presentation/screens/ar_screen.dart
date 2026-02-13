import 'package:flutter/material.dart';
import 'package:ar_flutter_plugin/ar_flutter_plugin.dart';
import 'package:vector_math/vector_math_64.dart' as vector;

class ARScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Intervención AR')),
      body: ARView(
        onARViewCreated: (controller) {
          controller.addArNode(
            ARNode(
              type: NodeType.localGLTF2,
              uri: "assets/3d_objects/cleaning_object.glb",
              scale: vector.Vector3(0.2, 0.2, 0.2),
              position: vector.Vector3(0, 0, -1),
            ),
          );
        },
      ),
    );
  }
}
