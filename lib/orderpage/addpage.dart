import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:jsr/style/colors.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../style/styles.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  String? selectedValue;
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
                                  color: AppColors
                                      .redbutton, //appTheme.scaffoldBackgroundColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    color: AppColors.divider.withOpacity(
                        0.3), //appTheme.dividerColor.withOpacity(0.3),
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
                                                    : "Beading Received ",
                                        style: appTheme.textTheme.bodySmall!
                                            .copyWith(color: AppColors.divider),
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
              height: 5.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 90.w,
                  height: 5.h,
                  // color: Colors.red,
                  color: AppColors.divider.withOpacity(
                      0.1), //appTheme.primaryColor.withOpacity(0.1),
                  child: DropdownButtonFormField2<String>(
                    value: selectedValue,
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedValue = newValue;
                      });
                    },
                    items: <String>['Option 1', 'Option 2', 'Option 3']
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    decoration: InputDecoration(
                      hintText: "Select Stitches",
                      hintStyle: appTheme.textTheme.titleMedium!
                          .copyWith(color: AppColors.divider),
                      disabledBorder: InputBorder.none,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 12.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 30.h,
            ),
            // Row(
            
            //   children: [
            //     Container(
            //       width: 85.w,
            //       height: 7.h,
            //       decoration: const BoxDecoration(
            //         color: AppColors.redbutton, //appTheme.errorColor,
            //         borderRadius: BorderRadius.all(
            //           Radius.circular(5),
            //         ),
            //       ),
            //       child: Center(
            //         child: Text(
            //           "Add",
            //           style: appTheme.textTheme.labelMedium!.copyWith(
            //             color: AppColors.background,
            //           ),
            //         ),
            //       ),
            //     ),
            //   ],
            // )
          ],
        ),
      ),
    );
  }
}
