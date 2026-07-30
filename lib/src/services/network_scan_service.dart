import 'dart:io';
import 'dart:async';

class NetworkScanService {
  /// Escaneo básico: recibe una subred en formato a.b.c.0/24 o una IP única.
  /// Devuelve lista de IPs que responden en el puerto RTSP (554) o HTTP cámara (80/8080).
  Future<List<String>> scanSubnet(String subnet) async {
    final found = <String>[];
    // Soportamos formato simple "192.168.1.0/24" o "192.168.1.1"
    if (subnet.contains('/')) {
      final base = subnet.split('/')[0];
      final parts = base.split('.');
      if (parts.length == 4) {
        final prefix = '${parts[0]}.${parts[1]}.${parts[2]}';
        // simple /24 scan
        final futures = <Future>[];
        for (int i = 1; i < 255; i++) {
          final ip = '$prefix.$i';
          futures.add(_probeIp(ip).then((ok) {
            if (ok) found.add(ip);
          }));
        }
        await Future.wait(futures);
        return found;
      }
    } else {
      final ok = await _probeIp(subnet);
      if (ok) found.add(subnet);
      return found;
    }
    return found;
  }

  Future<bool> _probeIp(String ip) async {
    // Intentamos conectar a puertos típicos de cámaras
    final ports = [554, 80, 8080];
    for (final port in ports) {
      try {
        final socket = await Socket.connect(ip, port, timeout: const Duration(seconds: 1));
        socket.destroy();
        return true;
      } catch (_) {
        // ignore
      }
    }
    return false;
  }
}
