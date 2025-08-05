import 'dart:convert';
import 'dart:developer';

import 'package:wpw/globals.dart' as globals;
import 'package:http/http.dart' as http;

class UserService {
  Future<Map<String, dynamic>> userLogin(
      String username, String password) async {
    final url = Uri.parse('${globals.API_URL}/tokens/create');

    try {
      final response = await http.post(url,
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode(<String, String>{
            'email': username,
            'password': password,
          }));

      return jsonDecode(response.body) as Map<String, dynamic>;
    } catch (e) {
      return {'success': false};
    }
  }

  Future<dynamic> getUser(String token) async {
    final url = Uri.parse('${globals.API_URL}/users');

    try {
      final response = await http.get(url, headers: <String, String>{
        'Authorization': 'Bearer $token',
      });

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<dynamic> updateUser(
      Map<String, dynamic> data, int id, String token) async {
    try {
      final url = Uri.parse('${globals.API_URL}/users/update/$id');
      final response = await http.put(url,
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode(data));
      print('api Call ,$data,$url');

      return jsonDecode(response.body);
    } catch (e) {
      print('error,$e');
      throw Exception('Failed to update user');
    }
  }

  Future<dynamic> registerUser(Map<String, dynamic> data) async {
    try {
      final url = Uri.parse('${globals.API_URL}/users/create');
      final response = await http.post(url,
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode(data));

      return jsonDecode(response.body);
    } catch (e) {
      throw Exception('Failed to create user');
    }
  }

  Future<dynamic> getToken(Map<String, dynamic> data) async {
    try {
      final url = Uri.parse('${globals.API_URL}/tokens/create');
      final response = await http.post(url,
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode(data));

      return jsonDecode(response.body);
    } catch (e) {
      throw Exception('Failed to create user');
    }
  }

  Future<Map<String, dynamic>> deleteUser(String token) async {
    final url = Uri.parse('${globals.API_URL}/users/me');

    try {
      final response = await http.delete(url, headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
      });

      return jsonDecode(response.body);
    } catch (e) {
      throw Exception('Failed to delete user');
    }
  }

  Future<Map<String, dynamic>> updateUserSettings(
      Map<String, bool> data, String token) async {
    final url = Uri.parse('${globals.API_URL}/users/settings');

    try {
      final response = await http.post(url,
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode({
            'notification': {
              'whatsapp': data['whatsapp'],
              'email': data['email'],
            }
          }));

      return jsonDecode(response.body) as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to update settings');
    }
  }

  Future<Map<String, dynamic>> sendContact(
      Map<String, dynamic> data, String token) async {
    final url = Uri.parse('${globals.API_URL}/contacts/create');

    try {
      final response = await http.post(url,
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode(data));
      log(response.body);

      return jsonDecode(response.body);
    } catch (e) {
      throw Exception('Failed to track order');
    }
  }

  Future<Map<String, dynamic>> sendResetPassword(String email) async {
    final url = Uri.parse('${globals.API_URL}/users/reset-link?email=$email');

    try {
      final response = await http.post(
        url,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      print(url);
      return jsonDecode(response.body) as Map<String, dynamic>;
    } catch (e) {
      return {
        'success': false,
        'error': {'message': 'Failed to send reset link'}
      };
    }
  }
}

