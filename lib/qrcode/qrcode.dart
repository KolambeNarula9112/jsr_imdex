import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class QrCode extends StatefulWidget {
  const QrCode({super.key});

  @override
  State<QrCode> createState() => _QrCodeState();
}

class _QrCodeState extends State<QrCode> {
  Barcode? result;
   QRViewController? controller;
   final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
   bool pushed=false;
   @override
   void reassemble(){
    super.reassemble();
    if(Platform.isAndroid){
      controller.pauseCamera();

    }
    controller!.resumeCamera();
   }
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: <Widget>[
          Expanded(
            flex: 3,
            // child: _buildQRView(context),
          ),
          Expanded(
            flex: 2,
            child: FittedBox(
              fit: BoxFit.contain,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  // Padding(
                  //   padding: EdgeInsets.all(20),
                  //   child: result !=null
                  //   ?Text("Barcode Type :${describeEnum(result!.format)} Data:${result!.code}")
                  //   :const Text('Scan a code'),
                  // ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
  Widget _buildQRView(BuildContext context){
    var scanArea= (MediaQuery.of(context).size.width>300 &&
    MediaQuery.of(context).size.height > 300)
    ?280.0
    :300.0

    return QRView(
      key: qrKey,
      onQRViewCreated: _onQRViewCreated,
      overlay:  QrScannerOverlayShape(
          borderColor: Colors.red,
          borderRadius: 10,
          borderLength: 30,
          borderWidth: 10,
          cutOutSize: scanArea),
          onPermissionSet: (ctrl,p)=>_onPermissionSet(context, ctrl, p),
      );
  }
  void _onQRViewCreated( QRViewController controller){
    setState(() {
      this.controller=controller;
    });
    controller.scannedDataStream.listen((scanData) {
      setState(() {
        result=scanData;
      });
      if(result? code!=null){
        controller.stopCamera();
        pushed=true;
// Navigator.push(
//             context,
//             MaterialPageRoute(
//                 builder: (context) => ScanDetailsScreen(
//                     qrcodeID: result!.code!.substring(29)))).then((value) {
//           pushed = false;
//         });

      }
    });
  }
  void _onPermissionSet(BuildContext context,QRViewController ctrl, bool p){
     log('${DateTime.now().toIso8601String()}_onPermissionSet $p');
     if(!p){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Permission Not Granted")),
      )
     }
  }
  @override
  void dispose(){
    controller.dispose();
    super.dispose();
  }
}
