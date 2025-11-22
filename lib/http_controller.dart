import 'dart:convert';
import 'package:http/http.dart' as http;

import 'user_model.dart';

class HttpController {
  // GANTI dengan endpoint MockAPI punyamu
  static const String baseUrl =
      'https://69212966512fb4140bdf8304.mockapi.io/users';

  /// GET /users --> ambil semua data
  Future<List<UserModel>> getUsers() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((e) => UserModel.fromJson(e)).toList();
    } else {
      throw Exception('Gagal ambil data: ${response.statusCode}');
    }
  }

  /// POST /users --> tambah data baru
  Future<UserModel> createUsers(String title, String description) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': title,
        'description': description,
      }),
    );

    if (response.statusCode == 201) {
      final Map<String, dynamic> jsonMap = jsonDecode(response.body);
      return UserModel.fromJson(jsonMap);
    } else {
      throw Exception('Gagal membuat data: ${response.statusCode}');
    }
  }
}