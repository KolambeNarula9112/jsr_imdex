import 'package:flutter/material.dart';
import 'package:jsr/apicalls/api_calls.dart';
import 'package:jsr/apicalls/api_url.dart';
import 'package:jsr/constants/constants.dart';
import 'package:jsr/model/scanner_model.dart';
import 'package:jsr/style/colors.dart';
import 'package:jsr/style/styles.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class DisplayQrPage extends StatefulWidget {
  final String qrData;
  final String qrcodeID;
  const DisplayQrPage(
      {required this.qrData, required this.qrcodeID, super.key});

  @override
  State<DisplayQrPage> createState() => _DisplayQrPageState();
}

class _DisplayQrPageState extends State<DisplayQrPage> {
  late Future<ScannerModel?> scanneresult;

  @override
  void initState() {
    super.initState();
    scanneresult = getDetail();
  }

  Future<ScannerModel?> getDetail() async {
    print("function started");
    APICalls apiCalls =
        APICalls(path: '$qrcodeURL/${widget.qrcodeID}', body: {});
    debugPrint('access token: ${Constants.tokenVal}');
    final response = await apiCalls.getData();
    if (response != null) {
      print("scan result:${response.toString()}");
      return ScannerModel.fromJson(json: response['body']);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Generated QR Code"),
      ),
      body: FutureBuilder<ScannerModel?>(
        future: scanneresult,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text("Error loading data"));
          } else if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("No data found"));
          } else {
            ScannerModel scanneresult = snapshot.data!;
            return Column(
              children: [
                QrImageView(
                  data: widget.qrData,
                  size: 200,
                  embeddedImageStyle: const QrEmbeddedImageStyle(
                    size: Size(100, 100),
                  ),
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
                                  left: 15.w,
                                  bottom: 2.h,
                                ),
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: index == 0
                                            ? "Po"
                                            : index == 1
                                                ? "Size"
                                                : index == 2
                                                    ? "Style"
                                                    : "Color",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Padding(
                                padding: EdgeInsets.only(
                                  left: 1.w,
                                  bottom: 2.h,
                                ),
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: ":",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Padding(
                                padding: EdgeInsets.only(
                                  left: 5.w,
                                  bottom: 2.h,
                                ),
                                child: RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: index == 0
                                            ? scanneresult
                                                    .buyerPoid!.ponumber ??
                                                "null"
                                            : index == 1
                                                ? scanneresult
                                                        .buyerPoData?.sizeno ??
                                                    "null"
                                                : index == 2
                                                    ? scanneresult
                                                            .buyerPoData
                                                            ?.styleno
                                                            ?.styleno ??
                                                        "null"
                                                    : scanneresult.buyerPoData
                                                            ?.colorid?.name ??
                                                        "null",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Colors.grey,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                )
              ],
            );
          }
        },
      ),
    );
  }
}
