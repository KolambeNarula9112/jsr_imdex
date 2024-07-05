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
          color: AppColors.background,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: 15.h,
                  left: 5.w,
                  right: 5.w,
                  bottom: 5.h,
                ),
                child: Container(
                  height: 25.w,
                  width: 75.w,
                  child: Image.asset(
                    'assets/images/logo.png',
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 5.w, right: 5.w),
                child: Text(
                  "Forget Your Password?",
                  style: appTheme.textTheme.displayLarge,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                    left: 12.w, right: 10.w, top: 2.h, bottom: 2.h),
                child: Text(
                  "Enter your email address and reset password Your Password.",
                  style: appTheme.textTheme.titleSmall,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 12.w, right: 12.w),
                child: TextFormField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.field,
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
                ),
              ),
              SizedBox(
                height: 4.h,
              ),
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
