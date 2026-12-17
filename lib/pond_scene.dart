import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class PondScene extends StatelessWidget {
  const PondScene({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          ModelViewer(
            src: 'assets/models/pond_scene.glb',
            alt: 'A heron standing at the edge of a quiet pond',
            autoRotate: false,
            cameraControls: true,
            cameraOrbit: '0deg 75deg 4m',
            fieldOfView: '35deg',
            backgroundColor: const Color(0xFF87CEEB),
            environmentImage: 'assets/images/skybox.jpg',
            exposure: 1.2,
            shadowSoftness: 2.0,
          ),
          Positioned(
            top: 40,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.info_outline, color: Colors.white70),
              onPressed: () => _showInfo(context),
            ),
          ),
        ],
      ),
    );
  }

  void _showInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('🦢 Heron & Pond'),
        content: const Text('Drag to rotate • Pinch to zoom\n\nA quiet moment.'),
        backgroundColor: const Color(0xFF2E4A3B),
        titleTextStyle: const TextStyle(color: Colors.white),
        contentTextStyle: const TextStyle(color: Colors.white70),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Quiet', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
