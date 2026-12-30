import 'dart:async';
import 'dart:convert';
import 'dart:io';

<<<<<<< HEAD
import 'package:http/http.dart' as http;

import 'app_link.dart';
import '../../features/data/models/product_model.dart';

export '../../features/data/models/product_model.dart';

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
      if (header != null) ...header,
      if (token != null) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http
          .post(Uri.parse(url), headers: headers, body: jsonEncode(body))
          .timeout(_timeout);
      return _processResponse(response);
    } on SocketException {
      throw Exception('No Internet connection available.');
    } on TimeoutException {
      throw Exception('Server connection timeout.');
    }
  }

  static Future<dynamic> getData(String url) async {
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: const {'Accept': 'application/json'},
      ).timeout(_timeout);
      return _processResponse(response);
    } on SocketException {
      throw Exception('No Internet connection available.');
    } on TimeoutException {
      throw Exception('Server connection timeout.');
    }
  }

  static dynamic _processResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return null;
      return jsonDecode(response.body);
    }
    if (response.statusCode == 400) {
      throw Exception('Bad Request: ${response.body}');
    }
    if (response.statusCode == 401 || response.statusCode == 403) {
      throw Exception('Unauthorized access. Verification required.');
    }
    if (response.statusCode >= 500) {
      throw Exception('Server Error: ${response.statusCode}');
    }
    throw Exception('Unexpected error: ${response.statusCode}');
  }

  static Future<List<Product>> products() async {
    final data = await getData('${AppLink.baseUrl}/products') as List;
    return data
        .map((item) => Product.fromJson(Map<String, dynamic>.from(item as Map)))
        .toList();
  }

  static Future<Product> product(int id) async {
    final data = await getData('${AppLink.baseUrl}/products/$id');
    return Product.fromJson(Map<String, dynamic>.from(data as Map));
=======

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
>>>>>>> e77e7802bc64e3455c34de741c90c2295b31d697
  }
}
