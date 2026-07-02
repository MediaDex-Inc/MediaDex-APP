
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:mediadex_app/features/Media/models/media.dart';

Future<List<Media>> getAllMedia(String token) async {
   Map<String, String> headers = {
      'Content-type': 'application/json',
      'Accept': 'application/json',
      'Authorization': token,
    };

  try {
    final response = await http
        .get(
          Uri.parse(
            'http://mediadex-api.ddns.net:38080/api/v1/media',
          ),
            headers: headers,
        )
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final media = jsonDecode(response.body);
      return media.map((json) => Media.fromJson(json)).toList(); // Parse one by one then convert to list
      // return Media.fromJson(media);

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