import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants/app_constants.dart';

class ApiService {
  Future<List<Map<String, dynamic>>> fetchParkingData() async {
    try {
      final response = await http.get(
        Uri.parse('${AppConstants.apiBaseUrl}/posts?_limit=12'),
      );

      if (response.statusCode != 200) {
        throw Exception(
          'Server error: ${response.statusCode}',
        );
      }

      final decoded = jsonDecode(response.body);

      if (decoded is! List) {
        throw Exception('Invalid API response.');
      }

      return decoded
          .map<Map<String, dynamic>>(
            (item) => Map<String, dynamic>.from(item as Map),
      )
          .toList();
    } catch (e) {
      throw Exception('Unable to load parking data: $e');
    }
  }

  Future<Map<String, dynamic>> createBooking({
    required String slotId,
    required String vehicleNumber,
    required String duration,
  }) async {
    final response = await http.post(
      Uri.parse('${AppConstants.apiBaseUrl}/posts'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'slotId': slotId,
        'vehicleNumber': vehicleNumber,
        'duration': duration,
      }),
    );

    if (response.statusCode != 201) {
      throw Exception('Unable to create booking.');
    }

    return Map<String, dynamic>.from(
      jsonDecode(response.body) as Map,
    );
  }
}