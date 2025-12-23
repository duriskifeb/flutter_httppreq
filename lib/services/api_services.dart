import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_httppreq/models/user.dart';
  
class ApiService {
  // Mengambil data User dari API
  Future<List<User>> fetchUsers() async {
    final uri = Uri.parse('https://dummyjson.com/users');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      // Decode JSON response
      final Map<String, dynamic> data = jsonDecode(response.body);
      
      // Ambil list 'users' dari object JSON
      final List<dynamic> usersJson = data['users'];

      // Konversi List JSON menjadi List<User>
      return usersJson.map((json) => User.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load users (status: ${response.statusCode})');
    }
  }
}