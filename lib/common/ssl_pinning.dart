import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart' as io_client;

const _certificateAssetPath = 'certificate/_.themoviedb.org.pem';

Future<http.Client> createSSLPinningClient() async {
  final sslCert = await rootBundle.load(_certificateAssetPath);
  final securityContext = SecurityContext(withTrustedRoots: false);
  securityContext.setTrustedCertificatesBytes(sslCert.buffer.asUint8List());

  final httpClient = HttpClient(context: securityContext);
  httpClient.badCertificateCallback =
      (X509Certificate cert, String host, int port) => false;

  return io_client.IOClient(httpClient);
}
