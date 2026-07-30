import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/network_scan_service.dart';

class NetworkScanScreen extends StatefulWidget {
  const NetworkScanScreen({super.key});

  @override
  State<NetworkScanScreen> createState() => _NetworkScanScreenState();
}

class _NetworkScanScreenState extends State<NetworkScanScreen> {
  final TextEditingController _subnetController =
      TextEditingController(text: '192.168.1.0/24');
  bool _scanning = false;
  List<String> _found = [];

  Future<void> _scan() async {
    setState(() {
      _scanning = true;
      _found = [];
    });
    final service = Provider.of<NetworkScanService>(context, listen: false);
    final results = await service.scanSubnet(_subnetController.text);
    setState(() {
      _found = results;
      _scanning = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Escanear cámaras en red')),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              TextField(
                controller: _subnetController,
                decoration: const InputDecoration(
                    labelText: 'Subred', hintText: 'ej: 192.168.1.0/24'),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: _scanning ? null : _scan,
                child: Text(_scanning ? 'Escaneando...' : 'Iniciar escaneo'),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: _scanning
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.builder(
                        itemCount: _found.length,
                        itemBuilder: (_, i) => ListTile(
                          title: Text(_found[i]),
                          leading: const Icon(Icons.camera),
                        ),
                      ),
              ),
            ],
          ),
        ));
  }
}
