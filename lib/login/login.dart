import 'package:flutter/material.dart';
import 'package:jsr/approve-reject/printpage.dart';
import 'package:jsr/dashboard/dashboardpage.dart';
import 'package:jsr/style/styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../approve-reject/addpage.dart';
import '../approve-reject/approve_rejectpage.dart';
import '../forget/forget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: 100.h,
        width: 100.w,
        color: appTheme.backgroundColor,
        // decoration: const BoxDecoration(
        //   color: Colors.white,
        // ),
        // alignment: Alignment.topCenter,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: 10.h,
                left: 5.w,
                right: 5.w,
                bottom: 5.h,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 25.w,
                    width: 75.w,
                    child: Image.asset(
                      'assets/images/logo.png',
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  // color: Colors.blue,
                  height: 15.w,
                  width: 75.w,
                  child: Text(
                    "Login to your account",
                    style: appTheme.textTheme.displayLarge,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 5.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                    // color: Colors.blue,
                    color: appTheme.cardColor,
                    height: 15.w,
                    width: 75.w,
                    child: TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          Icons.mail_outline,
                        ),
                        hintText: "Enter Email Address",
                        hintStyle: appTheme.textTheme.titleSmall,
                        border: const OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 20,
                            color: Color(0xff080E121A),
                          ),
                          borderRadius: BorderRadius.all(
                            Radius.circular(10),
                          ),
                        ),
                      ),
                    )),
              ],
            ),
            SizedBox(
              height: 3.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                    color: appTheme.cardColor,
                    height: 15.w,
                    width: 75.w,
                    child: TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock_outline),
                        hintText: "Enter Your Password",
                        hintStyle: appTheme.textTheme.titleSmall,
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(10),
                          ),
                        ),
                      ),
                    )),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(top: 1.h, right: 6.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ForgetPage()));
                    },
                    child: Container(
                      width: 29.w,
                      height: 2.h,
                      child: Text(
                        "Forgot Password?",
                        style: appTheme.textTheme.titleSmall,
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 3.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
               onTap: () {
                  //  Navigator.push(context, MaterialPageRoute(builder: (context)=> DashboardPage()));
                     Navigator.push(context, MaterialPageRoute(builder: (context)=> const PrintPage()));
               },
                 
                  child: Container(
                    height: 13.w,
                    width: 75.w,
                    decoration: const BoxDecoration(
                      color: Color(0xffE03550),
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "Login",
                        style: appTheme.textTheme.labelLarge!.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
