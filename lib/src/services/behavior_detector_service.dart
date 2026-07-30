import 'dart:math';
import 'package:camera/camera.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:tflite_flutter_helper/tflite_flutter_helper.dart';

class BehaviorDetectorService {
  Interpreter? _interpreter;
  bool _modelLoaded = false;

  Future<void> loadModel() async {
    if (_modelLoaded) return;
    try {
      _interpreter = await Interpreter.fromAsset('assets/models/model.tflite');
      _modelLoaded = true;
    } catch (e) {
      // Si no tienes modelo, mantenemos el modo stub
      _modelLoaded = false;
    }
  }

  /// Recibe frames desde CameraImage y devuelve una etiqueta simple.
  /// Aquí está el esqueleto de integración; deberás adaptar el pre/postprocesado
  /// al modelo que uses (tamaño, normalización, canales).
  Future<String> runOnFrame(CameraImage image) async {
    if (!_modelLoaded || _interpreter == null) {
      // Stub de ejemplo: devuelve etiquetas aleatorias para demostrar UI.
      final labels = ['Normal', 'Empujón', 'Golpe', 'Acoso', 'Desconocido'];
      return labels[Random().nextInt(labels.length)];
    }

    // Ejemplo genérico (requiere adaptación):
    // 1) Convertir CameraImage YUV420 -> RGB bytes
    // 2) Resize al input del modelo
    // 3) Ejecutar _interpreter!.runForMultipleInputs or run
    // 4) Interpretar salida y devolver etiqueta
    //
    // Por simplicidad aquí devolvemos "Procesando (modelo)".
    return 'Procesando (modelo)';
  }
}
