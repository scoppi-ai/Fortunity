import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiService {
  static String get _baseUrl {
    if (kIsWeb) {
      return 'http://localhost:8100'; // Flutter Web
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:8100'; // Android emulator
    } else {
      return 'http://localhost:8100'; // iOS Simulator, Windows, macOS, etc.
    }
  }

  static Future<Map<String, dynamic>> getDailyAdvice(String birthdate) async {
    // Get local timezone offset in minutes
    final now = DateTime.now();
    final offset = now.timeZoneOffset.inMinutes;

    final uri = Uri.parse(
      '$_baseUrl/daily-advice?birthdate=$birthdate&timezone_offset=$offset',
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      print('🌐 API Response: $data');
      return data;
    } else {
      print('❌ Failed API call: ${response.statusCode}');
      throw Exception('Failed to fetch advice');
    }
  }
}
