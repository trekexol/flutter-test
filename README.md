# Detect Cameras & Behavior - Flutter template

Plantilla de app Flutter que detecta cámaras locales y en red y contiene un esqueleto para análisis de comportamiento con TFLite.

Archivos incluidos:
- pubspec.yaml
- lib/src/ ... (screens, services)
- android/ and ios/ manifest placeholders
- assets/models/ (puedes añadir tu modelo model.tflite y labels.txt aquí)

Para ejecutar:
1) Instala dependencias: flutter pub get
2) Abre en un dispositivo o emulador con cámara (o usa flutter run)
3) Añade tu modelo TFLite en assets/models/model.tflite si quieres detección real

Nota: El servicio de detección usa un "stub" si no hay modelo; añade tu modelo y ajusta el pre/postprocesado en lib/src/services/behavior_detector_service.dart
