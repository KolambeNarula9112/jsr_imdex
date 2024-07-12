import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:jsr/apicalls/api_calls.dart';
import 'package:jsr/apicalls/api_url.dart';
import 'package:jsr/constants/constants.dart';
import 'package:jsr/model/scanner_model.dart';
import 'package:jsr/model/vendor_model.dart';
import 'package:jsr/qrcode/qrcode.dart';
import 'package:jsr/style/colors.dart';
import 'package:jsr/style/styles.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../model/boxpacking_model.dart';
import 'demo.dart';
import 'package:pdf/widgets.dart' as pw;

class OrderPage extends StatefulWidget {
  const OrderPage({Key? key, required this.qrcodeID, required this.result})
      : super(key: key);
  final String qrcodeID;
  final Barcode result;

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  ScannerModel? scanneresult;
  VendorModel? vendor;
  BoxPackingModel? boxpacking;
  bool dataFetched = false;
  bool isLoading = false;
  String? selectedValue;
  String? selectedValue1;
  List<String> vendorNames = [];
  List<String> packingNames = [];
  final formKey = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();

  @override
  initState() {
    super.initState();
    intitializeData();
  }

  intitializeData() async {
    await getDetail();
    await getVendor();
    await getBoxPacking(scanneresult!.buyerPoid!.ponumber!);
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

  Future<void> getVendor() async {
    print("vendor list");
    try {
      APICalls apiCalls = APICalls(
        path: '$vendorURL',
        body: {},
      );
      final response = await apiCalls.getData();
      if (response != null) {
        // print("company:${response.toString()}");
        setState(() {
          vendor = VendorModel.fromJson(json: response['body']);
          // print(
          //     "qwertyyyyyyy:${vendor!.data!.length}");
          if (vendor?.data != null && vendor!.data!.isNotEmpty) {
            vendorNames =
                List<String>.from(vendor!.data!.map((e) => e.companyName ?? ''))
                    .toList();

            setState(() {});

            if (vendorNames.isNotEmpty) {
              print("qwertyyyyyyy:$vendorNames");
            } else {
              print("No valid vendor names found.");
            }
          } else {
            print("No vendor data available.");
          }
          dataFetched = true;
        });
      }
    } catch (e) {
      // Handle any exceptions that might occur
      print("Error fetching vendor data: $e");
    }
  }

  Future<void> getBoxPacking(String ponumber) async {
    print("Box-Packing List");
    try {
      APICalls apiCalls = APICalls(
        path: "$packingURL/$ponumber",
        body: {},
      );
      final response = await apiCalls.getData();
      if (response != null) {
        print("boxpacking:${response.toString()}");
        setState(() {
          boxpacking = BoxPackingModel.fromJson(json: response['body']);
          print("123456789:${boxpacking!.boxPackings}");
          if (boxpacking?.boxPackings != null &&
              boxpacking!.boxPackings!.isNotEmpty) {
            packingNames = List<String>.from(
                boxpacking!.boxPackings!.map((e) => e.boxname ?? '')).toList();

            setState(() {});

            if (packingNames.isNotEmpty) {
              print("hey:$packingNames");
            } else {
              print("No valid packingNames names found.");
            }
          } else {
            print("No packingNames data available.");
          }
          dataFetched = true;
        });
      }
    } catch (e) {
      print("Error fetching packingNames data: $e");
    }
  }

  Future<void> updateSticherid(String selectedVendorName) async {
    if (scanneresult != null &&
        scanneresult!.buyerPoData != null &&
        vendor != null) {
      // Find the vendor data matching the selected vendor name
      var selectedVendor = vendor!.data!.firstWhere(
        (vendor) => vendor.companyName == selectedVendorName,
        orElse: () => Data(),
      );

      if (selectedVendor != null) {
        Beaderid newBeaderid = Beaderid(sId: selectedVendor.sId);

        setState(() {
          scanneresult!.buyerPoData!.beaderid = newBeaderid;
        });

        APICalls apiCalls = APICalls(
          path: "$updateURL/${widget.qrcodeID}",
          body: {
            'beaderid': newBeaderid.sId,
          },
        );

        try {
          var response = await apiCalls.patchData();
          if (response != null) {
            print('API call successful: ${response.toString()}');
            print('Updated sticherid to: ${newBeaderid.sId}');
          } else {
            print('API call returned null response');
          }
        } catch (e) {
          print('API call error: $e');
        }
      } else {
        print('Selected vendor not found');
      }
    } else {
      print('Scanner result, buyerPoData, or vendor data is null');
    }
  }

  Future<void> updateBoxPacking(String selectedBoxPacking) async {
    if (boxpacking != null && boxpacking!.boxPackings != null) {
      try {
        var selectedBox = boxpacking!.boxPackings!.firstWhere(
          (boxPacking) => boxPacking.boxname == selectedBoxPacking,
          orElse: () => BoxPackings(), // Provide a default if not found
        );

        if (selectedBox.sId != null) {
          String buyerPOId = widget.qrcodeID;

          APICalls apiCalls = APICalls(
            path: "$boxupdateURL", // Assuming sId is the identifier
            body: {
              'buyerPOId': buyerPOId,
              'boxPackingId': selectedBox.sId,
            },
          );

          var response = await apiCalls.patchData();

          if (response != null) {
            print('Box Packing updated successfully: ${response.toString()}');
            // Handle success scenario, update UI or perform further actions
          } else {
            print('Failed to update Box Packing');
            // Handle failure scenario if needed
          }
        } else {
          print('Selected Box Packing not found');
          // Handle scenario where selectedBox.sId is null or not found
        }
      } catch (e) {
        print('Error updating Box Packing: $e');
        // Handle error scenario if needed
      }
    } else {
      print('Missing required data: boxpacking, boxPackings, or qrcodeID');
      // Handle missing data scenario if needed
    }
  }

  Future<ScannerModel?> updateDetail(String currentstatus) async {
    String updatedStatus;
    switch (currentstatus) {
      case 'instore':
        updatedStatus = 'beading';
        break;
      case 'beading':
        updatedStatus = 'beading received';
        break;
      case 'beading received':
        updatedStatus = 'stitching';
        break;
      case 'stitching':
        updatedStatus = 'stitching received';
        break;
      case 'stitching received':
        updatedStatus = 'fit check';
        break;
      case 'fit check':
        updatedStatus = 'final repair';

        break;
      case 'final repair':
        updatedStatus = 'packing';
        break;
      case 'packing':
        updatedStatus = 'box packing';
        break;
      case 'box packing':
        updatedStatus = 'shipped';
        break;
      default:
        updatedStatus = currentstatus;
    }

    final api = APICalls(
      path: '$updateURL/${widget.qrcodeID}',
      body: {"currentstatus": updatedStatus},
    );
    final response = await api.patchData();

    if (response != null) {
      debugPrint("Update response: $response");
      final scanneresult = ScannerModel.fromJson(json: response);
      debugPrint("Parsed cart process: $scanneresult");
      if (scanneresult.buyerPoData!.currentstatus == updatedStatus) {
        debugPrint("Update successful!");
        return scanneresult;
      }
      debugPrint("Update failed: ${scanneresult.status}");
      return null;
    }

    debugPrint("API call failed or returned null response.");
    return null;
  }
Future<ScannerModel?> rejectButton(String currentstatus) async {
    String updatedStatus;
     switch (currentstatus) {
      case 'shipped':
        updatedStatus = 'box packing';
        break;
      case 'box packing':
        updatedStatus = 'packing';
        break;
      case 'packing':
        updatedStatus = 'final repair';
        break;
      case 'final repair':
        updatedStatus = 'fit check';
        break;
      case 'fit check':
        updatedStatus = 'stitching received';
        break;
      case 'stitching received':
        updatedStatus = 'stitching';

        break;
      case 'stitching':
        updatedStatus = 'beading received';
        break;
      case 'beading received':
        updatedStatus = 'beading';
        break;
      case 'beading':
        updatedStatus = 'instore';
        break;
      default:
        updatedStatus = currentstatus;
    }
   

    final api = APICalls(
      path: '$updateURL/${widget.qrcodeID}',
      body: {"currentstatus": updatedStatus},
    );
    final response = await api.patchData();

    if (response != null) {
      debugPrint("reject response: $response");
      final scanneresult = ScannerModel.fromJson(json: response);
      debugPrint("Parsed cart process: $scanneresult");
      if (scanneresult.buyerPoData!.currentstatus == updatedStatus) {
        debugPrint("reject successful!");
        return scanneresult;
      }
      debugPrint("reject failed: ${scanneresult.status}");
      return null;
    }

    debugPrint("API call failed or returned null response.");
    return null;
  }
  void _generatePdfAndPrint(ScannerModel scanneresult) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Center(
              child: pw.Column(
            children: [
              pw.Text("JSR IMPEX", style: const pw.TextStyle(fontSize: 30)),
              pw.SizedBox(height: 20),
              pw.BarcodeWidget(
                barcode: pw.Barcode.qrCode(),
                data: widget.result!.code!,
                width: 200,
                height: 200,
              ),
              pw.SizedBox(height: 20),
              _buildDetailsTable(scanneresult),
            ],
          ));
        },
      ),
    );

    await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdf.save());
  }

  pw.Widget _buildDetailsTable(ScannerModel scanneresult) {
    return pw.Padding(
        padding: pw.EdgeInsets.only(left: 40.w, top: 3.h),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text("Po: ${scanneresult.buyerPoid!.ponumber ?? "null"}",
                style: const pw.TextStyle(fontSize: 30)),
            pw.SizedBox(
              height: 20,
            ),
            pw.Text("Size: ${scanneresult.buyerPoData?.sizeno ?? "null"}",
                style: const pw.TextStyle(fontSize: 30)),
            pw.SizedBox(
              height: 20,
            ),
            pw.Text(
                "Style: ${scanneresult.buyerPoData?.styleno?.styleno ?? "null"}",
                style: const pw.TextStyle(fontSize: 30)),
            pw.SizedBox(
              height: 20,
            ),
            pw.Text(
                "Color: ${scanneresult.buyerPoData?.colorid?.abbreviation ?? "null"}",
                style: const pw.TextStyle(fontSize: 30)),
            pw.SizedBox(
              height: 20,
            ),
            pw.Text(
                "Beader: ${scanneresult.buyerPoData!.beaderid!.companyName ?? "null"}",
                style: const pw.TextStyle(fontSize: 30)),
            pw.SizedBox(height: 30),
            pw.SizedBox(
              height: 20,
            ),
          ],
        ));
  }

  @override
  Widget build(BuildContext context) {
    if (scanneresult?.buyerPoData?.currentstatus?.toLowerCase() ==
            'beading received' &&
        !dataFetched) {
      getVendor();
    }
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Stack(
        children: [
          if (dataFetched)
            SingleChildScrollView(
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
                                        text: " ",
                                        style: appTheme.textTheme.bodyMedium,
                                      ),
                                      TextSpan(
                                        text:
                                            scanneresult!.buyerPoid!.ponumber ??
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
                                          left: 5.w,
                                          bottom: 3.h,
                                        ),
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
                                      flex: 4,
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
                    if (scanneresult!.buyerPoData!.currentstatus!
                            .toLowerCase() ==
                        "beading received") ...[
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Column(
                          children: [
                            if (dataFetched)
                              Form(
                                key: formKey,
                                child: DropdownButtonFormField2<String>(
                                  value: selectedValue,
                                  onChanged: (String? newValue) {
                                    setState(() {
                                      selectedValue = newValue;
                                    });
                                  },
                                  items: vendorNames
                                      .map<DropdownMenuItem<String>>(
                                          (String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                  decoration: InputDecoration(
                                    hintText: "Select Stitches",
                                    hintStyle: appTheme.textTheme.titleMedium!
                                        .copyWith(
                                      color: AppColors.divider,
                                    ),
                                    disabledBorder: InputBorder.none,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5.0),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16.0,
                                      vertical: 12.0,
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please select a stitch';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                            if (!dataFetched)
                              const Center(
                                child: CircularProgressIndicator(),
                              ),
                            SizedBox(height: 20.h),
                            GestureDetector(
                              onTap: () async {
                                if (formKey.currentState?.validate() ?? false) {
                                  setState(() {
                                    isLoading = true;
                                  });
                                  if (scanneresult != null &&
                                      scanneresult!.buyerPoData != null) {
                                    String? currentstatus = scanneresult!
                                        .buyerPoData!.currentstatus;
                                    if (currentstatus != null) {
                                      print(
                                          'Current status: $currentstatus'); // Print statement added
                                      updateSticherid(selectedValue!);
                                      var response =
                                          await updateDetail(currentstatus);
                                      if (response != null) {
                                        setState(() {
                                          isLoading = false; // Hide loader
                                        });
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const QrCode()),
                                        );
                                      } else {
                                        setState(() {
                                          isLoading = false; // Hide loader
                                        });
                                        print('Update failed');
                                      }
                                    } else {
                                      setState(() {
                                        isLoading = false; // Hide loader
                                      });
                                      print('Current status is null');
                                    }
                                  } else {
                                    setState(() {
                                      isLoading = false; // Hide loader
                                    });
                                    print('Cart process or buyer data is null');
                                  }
                                }
                              },
                              child: Container(
                                height: 7.h,
                                color: AppColors.redbutton.withOpacity(0.5),
                                child: Center(
                                  child: Text(
                                    "Add",
                                    style: appTheme.textTheme.labelMedium!
                                        .copyWith(color: AppColors.background),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                    ] else if (scanneresult?.buyerPoData?.currentstatus
                            ?.toLowerCase() ==
                        'final repair') ...[
                      Column(
                        children: [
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
                            child: Center(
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
                                  GestureDetector(
                                    onTap: () async {
                                      if (scanneresult != null) {
                                        final result = await scanneresult;
                                        if (result != null) {
                                          print("Download");
                                          _generatePdfAndPrint(result);
                                        }
                                      }
                                    },
                                    child: Text(
                                      "Print Label",
                                      style: appTheme.textTheme.bodySmall!
                                          .copyWith(
                                        color: AppColors.print,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 25.h,
                          ),
                          GestureDetector(
                            onTap: () async {
                              setState(() {
                                isLoading = true; // Show loader
                              });
                              if (scanneresult != null &&
                                  scanneresult!.buyerPoData != null) {
                                String? currentstatus =
                                    scanneresult!.buyerPoData!.currentstatus;
                                if (currentstatus != null) {
                                  var response =
                                      await updateDetail(currentstatus);
                                  if (response != null) {
                                    setState(() {
                                      isLoading = false; // Hide loader
                                    });
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => const QrCode()),
                                    );
                                  } else {
                                    setState(() {
                                      isLoading = false; // Hide loader
                                    });
                                    print('Update failed');
                                  }
                                } else {
                                  setState(() {
                                    isLoading = false; // Hide loader
                                  });
                                  print('Current status is null');
                                }
                              } else {
                                setState(() {
                                  isLoading = false; // Hide loader
                                });
                                print('Cart process or buyer data is null');
                              }
                            },
                            child: Container(
                              width: 85.w,
                              height: 7.h,
                              decoration: const BoxDecoration(
                                color: AppColors.divider,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5)),
                              ),
                              child: Center(
                                child: Text(
                                  "Go to Scanner",
                                  style: appTheme.textTheme.labelMedium!
                                      .copyWith(color: AppColors.background),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ] else if (scanneresult?.buyerPoData?.currentstatus
                                ?.toLowerCase() ==
                            'stitching received' ||
                        scanneresult?.buyerPoData?.currentstatus
                                ?.toLowerCase() ==
                            'box packing') ...[
                      Padding(
                        padding:
                            EdgeInsets.only(left: 5.h, right: 5.h, top: 35.h),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () async {
                                setState(() {
                                  isLoading = true; // Show loader
                                });
                                if (scanneresult != null &&
                                    scanneresult!.buyerPoData != null) {
                                  String? currentstatus =
                                      scanneresult!.buyerPoData!.currentstatus;
                                  if (currentstatus != null) {
                                    var response =
                                        await updateDetail(currentstatus);
                                    if (response != null) {
                                      setState(() {
                                        isLoading = false; // Hide loader
                                      });
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const QrCode()),
                                      );
                                    } else {
                                      setState(() {
                                        isLoading = false; // Hide loader
                                      });
                                      print('Update failed');
                                    }
                                  } else {
                                    setState(() {
                                      isLoading = false; // Hide loader
                                    });
                                    print('Current status is null');
                                  }
                                } else {
                                  setState(() {
                                    isLoading = false; // Hide loader
                                  });
                                  print('Cart process or buyer data is null');
                                }
                              },
                              child: Container(
                                // width: 90.w,
                                height: 7.h,
                                color: AppColors.redbutton.withOpacity(0.5),
                                child: Center(
                                  child: Text(
                                    "Add",
                                    style: appTheme.textTheme.labelMedium!
                                        .copyWith(color: AppColors.background),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ] else if (scanneresult?.buyerPoData?.currentstatus
                            ?.toLowerCase() ==
                        'packing') ...[
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Column(
                          children: [
                            Form(
                              key: formKey2,
                              child: DropdownButtonFormField2<String>(
                                value: selectedValue1,
                                onChanged: (String? newValue) {
                                  setState(() {
                                    selectedValue1 = newValue;
                                  });
                                },
                                items: packingNames
                                    .map<DropdownMenuItem<String>>(
                                        (String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                decoration: InputDecoration(
                                  hintText: "Box List",
                                  hintStyle:
                                      appTheme.textTheme.titleMedium!.copyWith(
                                    color: AppColors.divider,
                                  ),
                                  disabledBorder: InputBorder.none,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5.0),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16.0,
                                    vertical: 12.0,
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please select a box';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            SizedBox(height: 20.h),
                            GestureDetector(
                              onTap: () async {
                                if (formKey2.currentState?.validate() ??
                                    false) {
                                  setState(() {
                                    isLoading = true; // Show loader
                                  });
                                  if (scanneresult != null &&
                                      scanneresult!.buyerPoData != null) {
                                    String? currentstatus = scanneresult!
                                        .buyerPoData!.currentstatus;
                                    if (currentstatus != null) {
                                      print(
                                          'Current status111: $currentstatus'); // Print statement added
                                      updateBoxPacking(selectedValue1!);
                                      var response =
                                          await updateDetail(currentstatus);
                                      if (response != null) {
                                        setState(() {
                                          isLoading = false; // Hide loader
                                        });
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const QrCode()),
                                        );
                                      } else {
                                        setState(() {
                                          isLoading = false; // Hide loader
                                        });
                                        print('Update failed');
                                      }
                                    } else {
                                      setState(() {
                                        isLoading = false; // Hide loader
                                      });
                                      print('Current status is null');
                                    }
                                  } else {
                                    setState(() {
                                      isLoading = false; // Hide loader
                                    });
                                    print('Cart process or buyer data is null');
                                  }
                                }
                              },
                              child: Container(
                                height: 7.h,
                                color: AppColors.redbutton.withOpacity(0.5),
                                child: Center(
                                  child: Text(
                                    "Add",
                                    style: appTheme.textTheme.labelMedium!
                                        .copyWith(color: AppColors.background),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                    ] else ...[
                      Padding(
                        padding: EdgeInsets.only(
                          left: 10.w,
                          right: 10.w,
                        ),
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: "Write Your Comment",
                            hintStyle: appTheme.textTheme.labelSmall!
                                .copyWith(color: AppColors.blacktext),
                            border: const UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColors.divider,
                                width: 1.0,
                              ),
                            ),
                            enabledBorder: const UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColors.divider,
                                width: 1.0,
                              ),
                            ),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10.h),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                            if (!emailRegex.hasMatch(value)) {
                              return 'Please enter a valid email address';
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: 22.h),
                      GestureDetector(
                        onTap: () async {
                          setState(() {
                            isLoading = true;
                          });
                          if (scanneresult != null &&
                              scanneresult!.buyerPoData != null) {
                            String? currentstatus =
                                scanneresult!.buyerPoData!.currentstatus;
                            if (currentstatus != null) {
                              var response = await updateDetail(currentstatus);
                              if (response != null) {
                                setState(() {
                                  isLoading = false; // Hide loader
                                });
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const QrCode()),
                                );
                              } else {
                                setState(() {
                                  isLoading = false; // Hide loader
                                });
                                print('Update failed');
                              }
                            } else {
                              setState(() {
                                isLoading = false; // Hide loader
                              });
                              print('Current status is null');
                            }
                          } else {
                            setState(() {
                              isLoading = false; // Hide loader
                            });
                            print('Cart process or buyer data is null');
                          }
                        },
                        child: Container(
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
                      ),
                      SizedBox(height: 5.h),
                      GestureDetector(
                       onTap: () async {
                          setState(() {
                            isLoading = true;
                          });
                          if (scanneresult != null &&
                              scanneresult!.buyerPoData != null) {
                            String? currentstatus =
                                scanneresult!.buyerPoData!.currentstatus;
                            if (currentstatus != null) {
                              var response = await rejectButton(currentstatus);
                              if (response != null) {
                                setState(() {
                                  isLoading = false; // Hide loader
                                });
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const QrCode()),
                                );
                              } else {
                                setState(() {
                                  isLoading = false; // Hide loader
                                });
                                print('Update failed');
                              }
                            } else {
                              setState(() {
                                isLoading = false; // Hide loader
                              });
                              print('Current status is null');
                            }
                          } else {
                            setState(() {
                              isLoading = false; // Hide loader
                            });
                            print('Cart process or buyer data is null');
                          }
                        },
                        child: Container(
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
                      ),
                    ],
                  ],
                ],
              ),
            )
          else
            const Center(child: CircularProgressIndicator()),
          if (isLoading)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }
}
