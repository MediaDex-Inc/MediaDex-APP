import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:mediadex_app/features/Auth/models/auth.dart';


Future<Auth> register(String email, String password, String username) async {
   Map<String, String> headers = {
      'Content-type': 'application/json',
      'Accept': 'application/json',
    };

    Map data = {
      "email": email,
      "password": password,
      "username": username
    };
    var body =  json.encode(data);

  try {
    final response = await http
        .post(
          Uri.parse(
            '${String.fromEnvironment("API_BASE_URL")}/auth/register',
          ),
            headers: headers,
            body: body,
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final tokens = jsonDecode(response.body);
      return Auth.fromJson(tokens); // Parse one by one then convert to list

    } else if (response.statusCode == 404) {
      throw Exception('Error: Endpoint not found!');
    } else {
      throw Exception('Error: Failed to load tokens!');
    }
  } on SocketException {
    throw Exception('No internet connection');
  } on TimeoutException {
    throw Exception('Request timed out');
  }
}

Future<Auth> login(String email, String password, String username) async {
   Map<String, String> headers = {
      'Content-type': 'application/json',
      'Accept': 'application/json',
    };

    Map data = {
      "email": email,
      "password": password,
      "username": username
    };
    var body =  json.encode(data);

  try {
    print("url: http://mediadex-api.ddns.net:38080/api/v1/auth/login");
    final response = await http
        .post(
          Uri.parse(
            // '${String.fromEnvironment("API_BASE_URL")}/auth/login',
            'http://mediadex-api.ddns.net:38080/api/v1/auth/login',
          ),
            headers: headers,
            body: body,
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final tokens = jsonDecode(response.body);
      return Auth.fromJson(tokens); // Parse one by one then convert to list

    } else if (response.statusCode == 404) {
      throw Exception('Error: Endpoint not found!');
    } else {
      throw Exception('Error: Failed to load tokens!');
    }
  } on SocketException {
    throw Exception('No internet connection');
  } on TimeoutException {
    throw Exception('Request timed out');
  }
}