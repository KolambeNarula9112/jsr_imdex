import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

import '../constants/constants.dart';

class APICalls{
  static const String baseURL = 'http://16.171.248.107:5000/';
  late final String path;
  late final Map<String, dynamic> body;

  late final http.Response? response;

   Future<Map<String, dynamic>?> postData({bool withHeader = true}) async {
    try {
      print(Uri.parse(baseURL + path));
      // print("request body: $body");
      if (withHeader) {
        response = await http.post(
          Uri.parse(baseURL + path),
          body: jsonEncode(body),
          headers: {
            'Authorization': 'Bearer ${Constants.tokenVal}',
            'Content-Type': 'application/json'
          },
        );
      } else {
        print(Uri.parse(baseURL + path));
        response = await http.post(
          Uri.parse(baseURL + path),
          body: body,
          // headers: {
          //   'Content-Type': 'application/json'
          // }
        );
      }
      // print('response body: ${response?.body}');
      return convert.jsonDecode((response?.body)!);
    } catch (e) {
      // print(e);
      print(
          '========\nPOST REQUEST ERROR: URL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }
}