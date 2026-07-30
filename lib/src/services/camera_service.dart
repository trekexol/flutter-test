import 'package:camera/camera.dart';

class CameraService {
  Future<List<CameraDescription>> getAvailableCameras() async {
    try {
      final cameras = await availableCameras();
      return cameras;
    } catch (e) {
      // Manejo simple de errores
      return [];
    }
  }
}
