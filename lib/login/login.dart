import 'package:flutter/material.dart';
import 'package:jsr/apicalls/api_url.dart';
import 'package:jsr/constants/constants.dart';
import 'package:jsr/model/login_model.dart';
import 'package:jsr/style/colors.dart';
import 'package:jsr/style/styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../apicalls/api_calls.dart';
import '../forget/forget.dart';
import '../qrcode/qrcode.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obsureText = true;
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
                    height: 20.w,
                    width: 80.w,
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
                      color: AppColors.field, //appTheme.cardColor,
                      height: 15.w,
                      width: 75.w,
                      child: TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Icons.mail_outline,
                          ),
                          hintText: "Enter Email Address",
                          hintStyle: appTheme.textTheme.titleSmall,
                          border: const OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 20,
                              color: AppColors.text, //Color(0xff080E121A),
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
                      color: AppColors.field, //appTheme.cardColor,
                      height: 15.w,
                      width: 75.w,
                      child: TextFormField(
                        controller: passwordController,
                        obscureText: _obsureText,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obsureText
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _obsureText = !_obsureText;
                              });
                            },
                          ),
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
              SizedBox(
                height: 1.h,
              ),
              Padding(
                padding: EdgeInsets.only(top: 1.h, right: 3.h),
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
                        width: 35.w,
                        height: 5.h,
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
                height: 1.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () async {
                      setState(() {
                        _isLoading = true;
                      });
                      final email = emailController.text;
                      final password = passwordController.text;
                      final loginResponse = await loginUser(email, password);
                      setState(() {
                        _isLoading = false;
                      });
                      if (loginResponse != null) {
                        if (loginResponse.status == "success") {
                          // Handle successful login, e.g., navigate to another page
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const QrCode()));
                          print('Login successful');
                        } else {
                          // Show error message
                          print('Login failed');
                        }
                      } else {
                        // Show error message
                        print('Login failed');
                      }
                    },
                    child: Container(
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
                          "Login",
                          style: appTheme.textTheme.labelLarge!.copyWith(
                            color: AppColors.background, //Colors.white,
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
      ),
    );
  }

Future<void> storedToken(String token) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('authToken', token);
  Constants.tokenVal = token;
  print("Stored token: $token");
}
  Future<LoginResponse?> loginUser(String email, String password) async {
    final api = APICalls(path:'$loginURL', body: { 
      "email": email,
      "password": password,

    });
      

    final response = await api.postData();

    if (response != null) {
      debugPrint('Login response: $response');
      final loginResponse = LoginResponse.fromJson(response);
      // debugPrint('Parsed response: ${loginResponse.toJson()}');
      if (loginResponse.status == "success") {
        await storedToken(loginResponse.accessToken);
      }
      return loginResponse;
    }
    return null;
  }
}
