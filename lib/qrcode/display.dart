import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class DisplayQrPage extends StatelessWidget {
  final String qrData;
  const DisplayQrPage({required this.qrData, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Generated QR Code'),
        centerTitle: true,
      ),
      body: Center(
        child: QrImageView(
          data: qrData,
          size: 280,
          embeddedImageStyle: const QrEmbeddedImageStyle(
            size: Size(100, 100),
          ),
        ),
      ),
    );
  }
}
