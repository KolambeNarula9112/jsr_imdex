import 'dart:async';
import 'package:flutter/material.dart';
import 'package:jsr/login/login.dart';
import 'package:jsr/style/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'constants/constants.dart';
import 'qrcode/qrcode.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  Constants.tokenVal = prefs.getString("authToken") ?? "";
  print("Tokennnnn:${Constants.tokenVal}");
  runApp(MyApp(initialToken: Constants.tokenVal));
}

class MyApp extends StatelessWidget {
  final String? initialToken;
  const MyApp({Key? key, this.initialToken}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(builder: (context, orientation, screenType) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home:  SplashScreen(initialToken:initialToken),
        // home: initialToken != null && initialToken!.isNotEmpty
        //     ? QrCode()
        //     : LoginPage(),
      );
    });
  }
}

class SplashScreen extends StatefulWidget {
   final String? initialToken;
   const SplashScreen({Key? key, this.initialToken}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
      const Duration(seconds: 3),
      () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context)=> widget.initialToken != null && widget.initialToken!.isNotEmpty
              ? const QrCode()
              : const LoginPage(),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100.h,
      width: 100.w,
      decoration: const BoxDecoration(
        color: AppColors.background,
      ),
      alignment: Alignment.center,
      child: SizedBox(
        height: 75.w,
        width: 75.w,
        child: Image.asset('assets/images/splash.png'),
      ),
    );
  }
}
