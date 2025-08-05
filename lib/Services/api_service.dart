import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:wpw/Models/Order.dart';
import 'package:wpw/Models/Payments.dart';
import 'package:wpw/Models/Service.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/globals.dart' as globals;
import 'package:path/path.dart' as path;

import '../Models/Inquiry.dart';

class ApiService {
  static const String API_URL = 'https://staging.api.wepaintwell.com/v1';
  PreferenceService preferenceService = PreferenceService();

  Future<List<Service>?> getAllServices() async {
    final url = Uri.parse('${API_URL}/services'); // Replace with your API key

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList
            .map((json) => Service.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<List<Order>> getAllOrders() async {
    String token = await preferenceService.getData('string', 'token');
    final url = Uri.parse('${API_URL}/orders');

    try {
      final response = await http.get(url, headers: <String, String>{
        'Authorization': 'Bearer ${token}',
      });

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList
            .map((json) => Order.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      throw Exception('Failed to get orders');
    } catch (e) {
      print(e);
      throw Exception('Failed to get orders');
    }
  }

  Future<List<Inquiry>?> getAllInquiries() async {
    String token = await preferenceService.getData('string', 'token');
    final url = Uri.parse('${globals.API_URL}/inquiries');

    try {
      final response = await http.get(url, headers: <String, String>{
        'Authorization': 'Bearer $token',
      });

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList
            .map((json) => Inquiry.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<bool> updateOrderDescription(int orderId, List<File> medias) async {
    String token = await preferenceService.getData('string', 'token');
    final url = Uri.parse('$API_URL/orders/create-about');

    try {
      var request = http.MultipartRequest('POST', url);

      // Add Authorization Header
      request.headers['Authorization'] = 'Bearer $token';

      // Add text fields
      request.fields['about'] = 'about';
      request.fields['id_order'] = orderId.toString();

      int count = 0;
      for (var file in medias) {
        request.files.add(await http.MultipartFile.fromPath(
          'visual[$count][file]',
          file.path,
          filename: path.basename(file.path),
        ));
      }

      var response = await request.send();

      final res = jsonDecode(await response.stream.bytesToString());

      if (res['success'] == true) {
        return true;
      }

      return false;
    } catch (e) {
      print(e);
      throw Exception('Failed to update order description');
    }
  }

  Future<bool> updateOrder(int orderId, String body) async {
    String token = await preferenceService.getData('string', 'token');
    final url = Uri.parse('$API_URL/orders/update/$orderId');

    try {
      final response = await http.put(url,
          headers: <String, String>{
            'Authorization': 'Bearer ${token}',
          },
          body: body);

      if (response.statusCode == 201) {
        return true;
      }

      return false;
    } catch (e) {
      print(e);
      throw Exception('Failed to update order description');
    }
  }

  Future<Map<String, dynamic>> trackOrder(String trackNumber) async {
    String token = await preferenceService.getData('string', 'token');
    final url =
        Uri.parse('${API_URL}/orders/track'); // Replace with your API key

    try {
      final response = await http.post(url,
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer ${token}',
          },
          body: jsonEncode({'trackNumber': trackNumber}));

      return jsonDecode(response.body);
    } catch (e) {
      throw Exception('Failed to track order');
    }
  }

  Future<Map<String, dynamic>> getOrderHistory(int orderId) async {
    String token = await preferenceService.getData('string', 'token');
    final url = Uri.parse(
        '$API_URL/orders/history/$orderId'); // Replace with your API key

    try {
      final response = await http.get(url, headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer ${token}',
      });
      return jsonDecode(response.body);
    } catch (e) {
      throw Exception('Failed to track order');
    }
  }

  double parsePrice(dynamic price) {
    if (price is double) {
      return price;
    } else if (price is int) {
      return price.toDouble();
    } else if (price is String) {
      return double.tryParse(price) ?? 0.0;
    }
    return 0.0;
  }

  Future<List<dynamic>> getFAQ() async {
    String token = await preferenceService.getData('string', 'token');
    final url = Uri.parse('${API_URL}/faq'); // Replace with your API key

    try {
      final response = await http.get(url, headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer ${token}',
      });

      final decode = jsonDecode(response.body);
      return decode['faqs'];
    } catch (e) {
      throw Exception('Failed to track order');
    }
  }

  Future<List<dynamic>> getColorSuggestions(String search) async {
    String token = await preferenceService.getData('string', 'token');
    final url =
        Uri.parse('${API_URL}/colors/lookup'); // Replace with your API key

    if (search == '') {
      search = '0';
    }
    try {
      final response = await http.post(url,
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
            'Authorization': 'Bearer ${token}',
          },
          body: jsonEncode({'color': search}));

      final decode = jsonDecode(response.body);
      return decode['colors'];
    } catch (e) {
      throw Exception('No suggestions');
    }
  }

  Future<List<Payments>> getPaymentHistory() async {
    String token = await preferenceService.getData('string', 'token');
    final url = Uri.parse('${API_URL}/payments/history');

    try {
      final response = await http.get(url, headers: <String, String>{
        'Authorization': 'Bearer ${token}',
      });

      if (response.statusCode == 200) {
        log('Response: ${response.body}');

        final List<dynamic> data = jsonDecode(response.body)['data'];
        final payments = data.map((item) => Payments.fromJson(item)).toList();
        return payments;
      }
      throw Exception('Failed to get orders');
    } catch (e) {
      print(e);
      throw Exception('Failed to get orders');
    }
  }
}
