import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:jsr/style/colors.dart';
import 'package:jsr/style/styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ApproveRejectPage extends StatefulWidget {
  const ApproveRejectPage({super.key});

  @override
  State<ApproveRejectPage> createState() => _ApproveRejectPageState();
}

class _ApproveRejectPageState extends State<ApproveRejectPage> {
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
              color: AppColors.redbutton.withOpacity(0.1),//appTheme.scaffoldBackgroundColor.withOpacity(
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
                                  color: AppColors.redbutton,//appTheme.scaffoldBackgroundColor,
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
                                                    : "In Beading/In Stitching",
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
              height: 10.h,
            ),
            Container(
              width: 85.w,
              height: 15.h,
              child: TextFormField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 30.w, // Adjust the horizontal padding as needed
                  ),
                  hintText: "Write Your Comment ",
                  hintStyle: appTheme.textTheme.labelSmall!.copyWith(
                    color: AppColors.blacktext
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            Container(
              width: 85.w,
              height: 7.h,
              decoration: const BoxDecoration(
                color: AppColors.approved,//appTheme.hoverColor,
                borderRadius:  BorderRadius.all(
                  Radius.circular(5),
                ),
              ),
              child: Center(
                child: Text(
                  "Approved",
                  style: appTheme.textTheme.labelMedium!
                      .copyWith(color:AppColors.background),
                ),
              ),
            ),
            SizedBox(
              height: 5.h,
            ),
            Container(
              width: 85.w,
              height: 7.h,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.redbutton,//appTheme.errorColor,
                  width: 2.0,
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Center(
                child: Text(
                  "Reject",
                  style: appTheme.textTheme.labelMedium!.copyWith(
                    color: AppColors.redbutton,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
