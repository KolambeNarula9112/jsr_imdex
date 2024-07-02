import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:jsr/style/colors.dart';
import 'package:jsr/style/styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PrintPage extends StatefulWidget {
  const PrintPage({super.key});

  @override
  State<PrintPage> createState() => _PrintPageState();
}

class _PrintPageState extends State<PrintPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Colors.blue,
        toolbarHeight: 20,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: 100.w,
              height: 35.h,
              color: AppColors.redbutton.withOpacity(0.1),
              // color: appTheme.scaffoldBackgroundColor.withOpacity(
              //   0.1,
              // ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 3.h, left: 5.w),
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "PO#:",
                                style: appTheme.textTheme.bodyMedium,
                              ),
                              TextSpan(
                                text: "PO56814",
                                style: appTheme.textTheme.bodyMedium!.copyWith(
                                  color: AppColors.redbutton//appTheme.scaffoldBackgroundColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    color: AppColors.divider.withOpacity(0.3),//appTheme.dividerColor.withOpacity(0.3),
                    height: 3.h,
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: Padding(
                                  padding:
                                      EdgeInsets.only(left: 5.w, bottom: 3.h),
                                  child: RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: index == 0
                                              ? "Style"
                                              : index == 1
                                                  ? "Color"
                                                  : index == 2
                                                      ? "Size"
                                                      : "Current Status",
                                          style: appTheme.textTheme.bodyMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                // height: 5.h,
                                width: 15.w,
                              ),
                              Expanded(
                                flex: 3,
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: index == 0
                                            ? ":"
                                            : index == 1
                                                ? ":"
                                                : index == 2
                                                    ? ":"
                                                    : ":",
                                        style: appTheme.textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: index == 0
                                            ? "ST56814"
                                            : index == 1
                                                ? "Orange"
                                                : index == 2
                                                    ? "12"
                                                    : "Final Repair",
                                        style: appTheme.textTheme.bodySmall!
                                            .copyWith(
                                                color:AppColors.divider),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 7.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 85.w,
                  height: 7.h,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.print//appTheme.selectedRowColor,
                    ),
                    color: AppColors.print.withOpacity(0.2),
                    borderRadius: const BorderRadius.all(
                      Radius.circular(5),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/icons/print.png',
                        width: 7.w,
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      Text(
                        "Print Label",
                        style: appTheme.textTheme.bodySmall!.copyWith(
                          color: AppColors.print,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
