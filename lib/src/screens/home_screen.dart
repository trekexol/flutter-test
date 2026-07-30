import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detector - Menú')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.photo_camera),
            title: const Text('Cámaras del dispositivo'),
            subtitle: const Text('Lista y vista previa de cámaras locales'),
            onTap: () => Navigator.pushNamed(context, '/cameras'),
          ),
          ListTile(
            leading: const Icon(Icons.wifi_tethering),
            title: const Text('Escanear cámaras en red'),
            subtitle: const Text('Buscar cámaras IP (RTSP/HTTP) en la red local'),
            onTap: () => Navigator.pushNamed(context, '/network_scan'),
          ),
          ListTile(
            leading: const Icon(Icons.analytics),
            title: const Text('Detección de comportamiento'),
            subtitle: const Text('Analizar feed y detectar malos comportamientos'),
            onTap: () => Navigator.pushNamed(context, '/behavior'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Ajustes'),
            onTap: () {}, // placeholder
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('Acerca de'),
            onTap: () {}, // placeholder
          ),
        ],
      ),
    );
  }
}
