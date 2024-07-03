import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

import '../constants/constants.dart';

class APICalls {
  static const String baseURL = 'http://16.171.248.107:5000/';
  late final String path;
  late final Map<String, dynamic> body;

  late final http.Response? response;
  APICalls({required this.path, required this.body});

  Future<Map<String, dynamic>?> getData({bool withHeader = true}) async {
    try {
      http.Response response;
      if (withHeader) {
        response = await http.get(
          Uri.parse(baseURL + path),
          headers: {
            'Authorization': 'Bearer ${Constants.tokenVal}',
            'Content-Type': 'application/json',
          },
        );
      } else {
        response = await http.get(
          Uri.parse(baseURL + path),
          headers: {'Content-Type': 'application/json'},
        );
      }

      return {
        'statusCode': response.statusCode,
        'body': jsonDecode(response.body),
      };
    } catch (e) {
      print(
          '========\nGET REQUEST ERROR: URL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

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
        );
      }

      return convert.jsonDecode((response?.body)!);
    } catch (e) {
      print(
          '========\nPOST REQUEST ERROR: URL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }

  Future<Map<String, dynamic>?> patchData({bool withHeader = true}) async {
    try {
      print(Uri.parse(baseURL + path));
      if (withHeader) {
        response = await http.patch(
          Uri.parse(baseURL + path),
          body: jsonEncode(body),
          headers: {
            'Authorization': 'Bearer ${Constants.tokenVal}',
            'Content-Type': 'application/json'
          },
        );
      } else {
        print(Uri.parse(baseURL + path));
        response = await http.patch(
          Uri.parse(baseURL + path),
          body: body,
        );
      }

      return jsonDecode(response!.body);
    } catch (e) {
      print(
          '========\nPATCH REQUEST ERROR: URL: $baseURL$path\nREQUEST BODY: $body\nERROR: $e\n==========');
    }
    return null;
  }
}
