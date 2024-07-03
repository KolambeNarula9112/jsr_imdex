import 'dart:convert';
import 'dart:math';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:jsr/apicalls/api_calls.dart';
import 'package:jsr/apicalls/api_url.dart';
import 'package:jsr/constants/constants.dart';
import 'package:jsr/model/scanner_model.dart';
import 'package:jsr/style/colors.dart';
import 'package:jsr/style/styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ApproveRejectPage extends StatefulWidget {
  const ApproveRejectPage({Key? key, required this.qrcodeID}) : super(key: key);
  final String qrcodeID;

  @override
  State<ApproveRejectPage> createState() => _ApproveRejectPageState();
}

class _ApproveRejectPageState extends State<ApproveRejectPage> {
  ScannerModel? scanneresult;
  bool dataFetched = false;
  String? selectedValue;

  @override
  initState() {
    super.initState();
    getDetail();
  }

  Future<void> getDetail() async {
    print("function started");
    APICalls apiCalls =
        APICalls(path: '$qrcodeURL/${widget.qrcodeID}', body: {});
    debugPrint('accesss token: ${Constants.tokenVal}');
    await apiCalls.getData().then((response) {
      if (response != null) {
        print("scan result:${response.toString()}");
        setState(() {
          scanneresult = ScannerModel.fromJson(json: response['body']);
          dataFetched = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    print("ApproveRejectPage built");
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 20,
        automaticallyImplyLeading: false,
      ),
      body: dataFetched
          ? SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: 100.w,
                    height: 35.h,
                    color: AppColors.redbutton.withOpacity(0.1),
                    child: Column(
                      children: [
                        if (scanneresult != null)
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
                                        text: scanneresult!
                                                .buyerPoData?.styleno?.hscode ??
                                            "null",
                                        style: appTheme.textTheme.bodyMedium!
                                            .copyWith(
                                          color: AppColors.redbutton,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        Divider(
                          color: AppColors.divider.withOpacity(0.3),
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
                                        padding: EdgeInsets.only(
                                            left: 5.w, bottom: 3.h),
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
                                                style: appTheme
                                                    .textTheme.bodyMedium,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 15.w,
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: ":",
                                              style:
                                                  appTheme.textTheme.bodyMedium,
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
                                                  ? scanneresult!.buyerPoData
                                                          ?.styleno?.styleno ??
                                                      "null"
                                                  : index == 1
                                                      ? scanneresult!
                                                              .buyerPoData
                                                              ?.colorid
                                                              ?.name ??
                                                          "null"
                                                      : index == 2
                                                          ? scanneresult!
                                                                  .buyerPoData
                                                                  ?.sizeno ??
                                                              "null"
                                                          : scanneresult!
                                                                  .buyerPoData
                                                                  ?.currentstatus ??
                                                              "null",
                                              style: appTheme
                                                  .textTheme.bodySmall!
                                                  .copyWith(
                                                color: AppColors.divider,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  if (scanneresult?.buyerPoData?.currentstatus?.toLowerCase() !=
                          'shipped' &&
                      scanneresult?.buyerPoData?.currentstatus?.toLowerCase() !=
                          'instore') ...[
                    if (scanneresult?.buyerPoData?.currentstatus
                            ?.toLowerCase() ==
                        'packing') ...[
                      // Show dropdown if currentstatus is "packing"
                      Container(
                        width: 90.w,
                        height: 8.h,
                        color: AppColors.divider.withOpacity(0.2),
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
                            hintStyle: appTheme.textTheme.titleMedium!.copyWith(
                              color: AppColors.divider,
                            ),
                            disabledBorder: InputBorder.none,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 20.0,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                    ] else if (scanneresult?.buyerPoData?.currentstatus
                            ?.toLowerCase() ==
                        'final repair') ...[
                      // Show blue container if currentstatus is "final repair"
                      Container(
                        width: 85.w,
                        height: 7.h,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.print),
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
                      SizedBox(height: 10.h),
                    ] else ...[
                      // Show comment field, approve and reject buttons for other statuses
                      Container(
                        width: 85.w,
                        height: 15.h,
                        child: TextFormField(
                          decoration: InputDecoration(
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 30.w),
                            hintText: "Write Your Comment ",
                            hintStyle: appTheme.textTheme.labelSmall!
                                .copyWith(color: AppColors.blacktext),
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Container(
                        width: 85.w,
                        height: 7.h,
                        decoration: const BoxDecoration(
                          color: AppColors.approved,
                          borderRadius: BorderRadius.all(Radius.circular(5)),
                        ),
                        child: Center(
                          child: Text(
                            "Approved",
                            style: appTheme.textTheme.labelMedium!
                                .copyWith(color: AppColors.background),
                          ),
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Container(
                        width: 85.w,
                        height: 7.h,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.redbutton,
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Center(
                          child: Text(
                            "Reject",
                            style: appTheme.textTheme.labelMedium!
                                .copyWith(color: AppColors.redbutton),
                          ),
                        ),
                      ),
                    ],
                  ],
                ],
              ),
            )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}
