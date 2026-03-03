import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/xtream_credentials.dart';

class XtreamApiService {
  const XtreamApiService();

  Future<Map<String, dynamic>> authenticate(XtreamCredentials credentials) async {
    final response = await http.get(credentials.toPlayerApiUri());

    if (response.statusCode != 200) {
      throw Exception('Login failed (${response.statusCode}).');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<List<dynamic>> fetchLiveCategories(XtreamCredentials credentials) async {
    final uri = Uri.parse('${credentials.serverUrl}/player_api.php').replace(
      queryParameters: {
        'username': credentials.username,
        'password': credentials.password,
        'action': 'get_live_categories',
      },
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Could not load categories.');
    }

    return jsonDecode(response.body) as List<dynamic>;
  }
}
