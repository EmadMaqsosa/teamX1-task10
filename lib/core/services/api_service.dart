

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class ApiService {

  static const Duration _timeout = Duration(seconds: 15);
  
static Future<dynamic> postData(
  String url, {
  required Map<String, dynamic> body,
  Map<String, String>? header,
  String? token,
}) async {
  final headers = <String, String>{
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (token != null) 'Authorization': 'Bearer $token',
  };

  final uri = Uri.parse(url);

  try {
    final response = await http
        .post(
          uri,
          headers: headers,
          body: jsonEncode(body),
        )
        .timeout(_timeout);

    return _processResponse(response);
  } on SocketException {
    throw Exception('No Internet connection available.');
  } on TimeoutException {
    throw Exception('Server connection timeout.');
  }
}


  static dynamic _processResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
      case 221:
        return jsonDecode(response.body);

      case 400:
        throw Exception('Bad Request: ${response.body}');

      case 401:
      case 403:
        throw Exception(
          'Unauthorized access. Verification required.',
        );

      case 500:
        throw Exception(
          'Server Error occurred with Status Code: ${response.statusCode}',
        );

      default:
        throw Exception(
          'Unexpected error occurred. Status Code: ${response.statusCode}',
        );
    }
  }
}
