import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../qrcode/qrcode.dart';
import '../style/styles.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        // automaticallyImplyLeading: false,
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
             Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const QrCode()));
          },
          child: Container(
            color: Colors.green,
            width: 35.w,
            height: 15.h,
            child: Center(
              child: Text(
                "Scan Now",
                style: appTheme.textTheme.displayLarge,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
