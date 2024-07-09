import 'package:flutter/material.dart';
import 'package:jsr/apicalls/api_calls.dart';
import 'package:jsr/apicalls/api_url.dart';
import 'package:jsr/constants/constants.dart';
import 'package:jsr/model/scanner_model.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:pdf/widgets.dart' as pw;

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

// Future<void> _generatePdfAndPrint(ScannerModel scanneresult) async {
//     final pdf = pw.Document();

//     pdf.addPage(
//       pw.Page(
//         build: (pw.Context context) {
//           return pw.Column(
//             children: [
//               pw.Container(
//                 width: 200,
//                 height: 200,
//                 child: pw.Image(
//                   pw.MemoryImage(
//                     (await QrPainter(
//                       data: widget.qrData,
//                       version: QrVersions.auto,
//                       gapless: false,
//                     ).toImageData(200))!
//                         .buffer
//                         .asUint8List(),
//                   ),
//                 ),
//               ),
//               pw.ListView.builder(
//                 itemCount: 4,
//                 itemBuilder: (context, index) {
//                   return pw.Row(
//                     children: [
//                       pw.Expanded(
//                         flex: 3,
//                         child: pw.Padding(
//                           padding: const pw.EdgeInsets.only(
//                             left: 15,
//                             bottom: 2,
//                           ),
//                           child: pw.Text(
//                             index == 0
//                                 ? "Po"
//                                 : index == 1
//                                     ? "Size"
//                                     : index == 2
//                                         ? "Style"
//                                         : "Color",
//                           ),
//                         ),
//                       ),
//                       pw.Expanded(
//                         flex: 1,
//                         child: pw.Padding(
//                           padding: const pw.EdgeInsets.only(
//                             left: 1,
//                             bottom: 2,
//                           ),
//                           child: pw.Text(":"),
//                         ),
//                       ),
//                       pw.Expanded(
//                         flex: 3,
//                         child: pw.Padding(
//                           padding: const pw.EdgeInsets.only(
//                             left: 5,
//                             bottom: 2,
//                           ),
//                           child: pw.Text(
//                             index == 0
//                                 ? scanneresult.buyerPoid!.ponumber ?? "null"
//                                 : index == 1
//                                     ? scanneresult.buyerPoData?.sizeno ?? "null"
//                                     : index == 2
//                                         ? scanneresult.buyerPoData?.styleno?.styleno ?? "null"
//                                         : scanneresult.buyerPoData?.colorid?.name ?? "null",
//                           ),
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               ),
//             ],
//           );
//         },
//       ),
//     );

//     await Printing.layoutPdf(
//       onLayout: (PdfPageFormat format) async => pdf.save(),
//     );
//   }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Generated QR Code"),
         actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () async {
              if (scanneresult != null) {
                final result = await scanneresult;
                if (result != null) {
                  // _generatePdfAndPrint(result);
                }
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: FutureBuilder<ScannerModel?>(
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
                                                  ? scanneresult.buyerPoData
                                                          ?.sizeno ??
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
                  ),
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
                                                  ? scanneresult.buyerPoData
                                                          ?.sizeno ??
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
      ),
    );
  }
}
