import 'package:flutter/material.dart';

class ScanDetailsScreen extends StatefulWidget {
  const ScanDetailsScreen({Key? key, required this.qrcodeID}) : super(key: key);
  final String qrcodeID;

  @override
  State<ScanDetailsScreen> createState() => _ScanDetailsScreenState();
}

class _ScanDetailsScreenState extends State<ScanDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan"),
      ),
    );
  }
}
