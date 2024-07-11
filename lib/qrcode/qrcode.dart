import 'dart:developer';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:jsr/orderpage/order_page.dart';
import 'package:jsr/login/login.dart';
import 'package:jsr/qrcode/display.dart';
import 'package:jsr/style/colors.dart';
import 'package:jsr/style/styles.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QrCode extends StatefulWidget {
  const QrCode({super.key});

  @override
  State<QrCode> createState() => _QrCodeState();
}

class _QrCodeState extends State<QrCode> {
  Barcode? result;
  QRViewController? controller;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  bool pushed = false;

  // In order to get hot reload to work we need to pause the camera if the platform
  // is android, or resume the camera if the platform is iOS.
  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller!.pauseCamera();
    }
    controller!.resumeCamera();
  }

  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('authToken');
    print("Token cleared");
  }

  void _logout() async {
    await clearToken();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text(
              "Scan a Code",
            ),
            const Spacer(),
            GestureDetector(
              onTap: _logout,
              child: Container(
                width: 20.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.field,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(15),
                  ),
                  border: Border.all(width: 2),
                ),
                child: Center(
                  child: Text(
                    "Logout",
                    style: appTheme.textTheme.titleSmall!.copyWith(
                      color: AppColors.divider,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            flex: 3,
            child: _buildQrView(context),
          ),
          // const Expanded(
          //   flex: 1,
          //   child: FittedBox(
          //     fit: BoxFit.contain,
          //   ),
          // ),
          // Expanded(
          //   flex: 2,
          //   child: FittedBox(
          //     fit: BoxFit.contain,
          //     child: Column(
          //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          //       children: <Widget>[
          //         // Padding(
          //         //   padding: const EdgeInsets.all(20),
          //         //   child: result != null
          //         //       ? Text(
          //         //           'Barcode Type: ${describeEnum(result!.format)} Data: ${result!.code}')
          //         //       : const Text('Scan a code'),
          //         // ),
          //         // GestureDetector(
          //         //   onTap: _logout,
          //         //   child:
          //         // )

          //         // ElevatedButton(
          //         //   onPressed: () {
          //         //     if (result != null) {
          //         //       Navigator.push(
          //         //         context,
          //         //         MaterialPageRoute(
          //         //           builder: (context) =>
          //         //               DisplayQrPage(qrData: result!.code!),
          //         //         ),
          //         //       );
          //         //     }
          //         //   },
          //         //   child: const Text('Show QR Code'),
          //         // )
          //       ],
          //     ),
          //   ),
          // )
        ],
      ),
    );
  }

  Widget _buildQrView(BuildContext context) {
    var scanArea = (MediaQuery.of(context).size.width > 300 &&
            MediaQuery.of(context).size.height > 300)
        ? 280.0
        : 300.0;

    return QRView(
      key: qrKey,
      onQRViewCreated: _onQRViewCreated,
      overlay: QrScannerOverlayShape(
          borderColor: Colors.red,
          borderRadius: 10,
          borderLength: 30,
          borderWidth: 10,
          cutOutSize: scanArea),
      onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    setState(() {
      this.controller = controller;
    });
    controller.scannedDataStream.listen((scanData) {
      setState(() {
        result = scanData;
      });
      if (result?.code != null) {
        controller.stopCamera();
        print('inside _onQRViewCreated123456 ${result?.code}');
        print('Scanned QR Code: ${result!.code}');
        pushed = true;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => OrderPage(
              qrcodeID: result!.code!.split('/').last,

              
              result: result!,
            ),
          ),
        ).then((value) {
          controller.resumeCamera();
          pushed = false;
        });
      }
    });
  }

  void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    log('${DateTime.now().toIso8601String()}_onPermissionSet $p');
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Permission Not Granted')),
      );
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
