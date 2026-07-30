import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'screens/camera_list_screen.dart';
import 'screens/network_scan_screen.dart';
import 'screens/behavior_detection_screen.dart';
import 'services/behavior_detector_service.dart';
import 'services/camera_service.dart';
import 'services/network_scan_service.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<CameraService>(create: (_) => CameraService()),
        Provider<NetworkScanService>(create: (_) => NetworkScanService()),
        Provider<BehaviorDetectorService>(
            create: (_) => BehaviorDetectorService()),
      ],
      child: MaterialApp(
        title: 'Detector de cámaras y comportamiento',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        initialRoute: '/',
        routes: {
          '/': (_) => const HomeScreen(),
          '/cameras': (_) => const CameraListScreen(),
          '/network_scan': (_) => const NetworkScanScreen(),
          '/behavior': (_) => const BehaviorDetectionScreen(),
        },
      ),
    );
  }
}
