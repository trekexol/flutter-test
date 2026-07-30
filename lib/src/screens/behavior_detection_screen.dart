import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/behavior_detector_service.dart';
import '../services/camera_service.dart';

class BehaviorDetectionScreen extends StatefulWidget {
  const BehaviorDetectionScreen({super.key});

  @override
  State<BehaviorDetectionScreen> createState() =>
      _BehaviorDetectionScreenState();
}

class _BehaviorDetectionScreenState extends State<BehaviorDetectionScreen> {
  CameraController? _controller;
  String _currentLabel = 'Esperando...';
  bool _analyzing = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    final camService = Provider.of<CameraService>(context, listen: false);
    final cams = await camService.getAvailableCameras();
    if (cams.isEmpty) return;
    _controller = CameraController(cams.first, ResolutionPreset.low,
        imageFormatGroup: ImageFormatGroup.yuv420);
    await _controller!.initialize();
    if (!mounted) return;
    setState(() {});
  }

  void _toggleAnalyze() async {
    final detector = Provider.of<BehaviorDetectorService>(context, listen: false);
    if (!_analyzing) {
      // start
      await detector.loadModel(); // carga el modelo (si aplica)
      await _controller!.startImageStream((CameraImage image) async {
        final label = await detector.runOnFrame(image);
        if (mounted) setState(() => _currentLabel = label);
      });
    } else {
      await _controller!.stopImageStream();
      setState(() => _currentLabel = 'Detenido');
    }
    setState(() => _analyzing = !_analyzing);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null || !_controller!.value.isInitialized) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detección de comportamiento')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Detección de comportamiento')),
      body: Stack(
        children: [
          CameraPreview(_controller!),
          Positioned(
            left: 12,
            top: 12,
            child: Container(
              padding: const EdgeInsets.all(8),
              color: Colors.black54,
              child: Text(
                'Estado: $_currentLabel',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _toggleAnalyze,
        child: Icon(_analyzing ? Icons.pause : Icons.play_arrow),
      ),
    );
  }
}
