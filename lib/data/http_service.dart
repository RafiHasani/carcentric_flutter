import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

class HttpService {
  HttpService._internal();

  static final HttpService _instance = HttpService._internal();

  factory HttpService() => _instance;

  late final http.Client httpClient;
  bool _isInitialized = false;

  Future<void> init() async {
    if (_isInitialized) return;

    // Load certificate and key from assets
    // final sslCert = await rootBundle.load('assets/cert.pem');
    // final keyBytes = await rootBundle.load('assets/key.pem');

    final SecurityContext context = SecurityContext(withTrustedRoots: false);

    // context.setTrustedCertificatesBytes(sslCert.buffer.asUint8List());
    // context.usePrivateKeyBytes(keyBytes.buffer.asUint8List());

    final HttpClient client = HttpClient(context: context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) {
        // For local dev: allow self-signed; WARNING: disable in production
        return true;
      };

    httpClient = IOClient(client);
    _isInitialized = true;
  }
}
