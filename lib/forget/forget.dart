import 'package:flutter/material.dart';
import 'package:jsr/style/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../style/styles.dart';

class ForgetPage extends StatefulWidget {
  const ForgetPage({super.key});

  @override
  State<ForgetPage> createState() => _ForgetPageState();
}

class _ForgetPageState extends State<ForgetPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Container(
          height: 80.h,
          width: 100.w,
          color: AppColors.background, //appTheme.backgroundColor,
          // decoration: const BoxDecoration(
          //   color: Colors.white,
          // ),
          // alignment: Alignment.topCenter,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: 15.h,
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
                    height: 25.w,
                    width: 78.w,
                    child: Text(
                      "Forget Your Password?",
                      style: appTheme.textTheme.displayLarge,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    // color: Colors.blue,
                    height: 15.w,
                    width: 75.w,
                    child: Text(
                      "Enter your email address and reset password Your Password.",
                      style: appTheme.textTheme.titleSmall,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      color: AppColors.field, //appTheme.cardColor,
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
                    height: 13.w,
                    width: 75.w,
                    decoration: const BoxDecoration(
                      color: AppColors.redbutton, //Color(0xffE03550),
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "Reset Password",
                        style: appTheme.textTheme.labelLarge!.copyWith(
                          color: AppColors.background, //Colors.white,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              Padding(
                padding: EdgeInsets.only(top: 1.h, left: 12.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 7.w,
                        height: 5.h,
                        child: const Icon(
                          Icons.arrow_back,
                        ),
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      "Back To Login",
                      style: appTheme.textTheme.titleSmall,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
