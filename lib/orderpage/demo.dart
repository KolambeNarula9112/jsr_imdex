import 'package:flutter/material.dart';

class DemoPage extends StatefulWidget {
  const DemoPage({super.key});

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            "pdf ",
          ),
        ),
      ),
      body: Center(
        child: Container(
          width: 150,
          height: 50,
          color: Colors.green,
          child: const Center(
            child: Text(
              "Print label",
            ),
          ),
        ),
      ),
    );
  }
}
