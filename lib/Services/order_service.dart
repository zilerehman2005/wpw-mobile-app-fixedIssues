import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:wpw/Models/Inquiry.dart';
import 'package:wpw/Models/Order.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/Services/stripe_service.dart';
import 'package:wpw/globals.dart' as globals;
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

class OrderService {
  PreferenceService preferenceService = PreferenceService();

  Future<dynamic> getEstimate(int serviceId, int locationId, Map<String, dynamic> params) async {
    final url = Uri.parse('${globals.API_URL}/services/$locationId/$serviceId/estimate');

    try {
      final response = await http.post(url,
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode(params));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<bool> createOrder(Map<String, dynamic> data) async {
    String token = await preferenceService.getData('string', 'token');
    final url = Uri.parse('${globals.API_URL}/orders/create'); // Replace with your API key
    logger.i(data);

    try {
      final response = await http.post(url,
          headers: <String, String>{
            'Authorization': 'Bearer ${token}',
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode(data));

      if (response.statusCode == 201) {
        final result = jsonDecode(response.body);
        globals.orderId = result['order'];
        globals.orderReference = result['reference'];

        return true;
      } else {
        print(response.body);
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<dynamic> getColorPalette(int serviceId) async {
    final url = Uri.parse('${globals.API_URL}/services/$serviceId');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        return data['properties']['colorPalette'];
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<dynamic> getRecommendedOptions(int numbers) async {
    final url = Uri.parse('${globals.API_URL}/colors/combinations');
    String token = await preferenceService.getData('string', 'token');

    try {
      final response = await http.post(url,
          headers: <String, String>{
            'Authorization': 'Bearer ${token}',
            'Content-Type': 'application/json; charset=UTF-8',
          },
          body: jsonEncode({'number_of_colors': numbers}));

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        return data['colors'];
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<dynamic> getAllOrders() async {
    String token = await preferenceService.getData('string', 'token');
    final url = Uri.parse('${globals.API_URL}/orders');

    try {
      final response = await http.get(url, headers: <String, String>{
        'Authorization': 'Bearer $token',
      });

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Order.fromJson(json as Map<String, dynamic>)).toList();
      }
      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<dynamic> getAllInquiries() async {
    String token = await preferenceService.getData('string', 'token');
    final url = Uri.parse('${globals.API_URL}/inquiries');

    try {
      final response = await http.get(url, headers: <String, String>{
        'Authorization': 'Bearer $token',
      });

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => Inquiry.fromJson(json as Map<String, dynamic>)).toList();
      }
      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<bool> createEstimateOnlyOrder(Map<String, dynamic> data, List<File> permitFiles, List<File> images) async {
    String token = await preferenceService.getData('string', 'token');
    final url = Uri.parse('${globals.API_URL}/orders/create');

    try {
      var request = http.MultipartRequest('POST', url);

      request.headers['Authorization'] = 'Bearer $token';

      request.fields['estimationOnly'] = 'true';
      request.fields['source'] = Platform.isIOS ? 'iphone' : 'android';
      request.fields['size'] = data['size'];
      request.fields['start_date'] = data['startDate'];
      request.fields['description'] = data['description'];
      request.fields['service_id'] = globals.serviceId.toString();

      int count = 0;
      for (var file in permitFiles) {
        request.files.add(await http.MultipartFile.fromPath(
          'permit_files[$count][file]',
          file.path,
          filename: path.basename(file.path),
        ));
      }

      count = 0;
      for (var file in images) {
        request.files.add(await http.MultipartFile.fromPath(
          'reference_images[$count][file]',
          file.path,
          filename: path.basename(file.path),
        ));
      }

      var response = await request.send();

      final res = jsonDecode(await response.stream.bytesToString());

      if (res['success'] == true) {
        globals.orderReference = res['reference'];
        return true;
      }

      return false;
    } catch (e) {
      print(e);
      throw Exception('Failed to update order description');
    }
  }
  Future<bool> createAboutOrder({
    required String orderId,
    required String description,
    required List<File> images,
  }) async {
    PreferenceService preferenceService = PreferenceService();
    String token = await preferenceService.getData('string', 'token') ?? '';

    final url = Uri.parse('${globals.API_URL}/orders/create-about');
    log('order...$orderId.$description...$images');

    try {
      var request = http.MultipartRequest('POST', url);

      request.headers['Authorization'] = 'Bearer $token';

      request.fields['source'] = Platform.isIOS ? 'iphone' : 'android';
      request.fields['description'] = description;
      request.fields['id_order'] = orderId;

      // Add image files to the request
      for (var i = 0; i < images.length; i++) {
        var file = images[i];
        request.files.add(
          await http.MultipartFile.fromPath(
            'files[$i][file]',
            file.path,
            filename: path.basename(file.path),
          ),
        );
      }

      var response = await request.send();

      // Read and decode the response
      final responseBody = await response.stream.bytesToString();
      final res = jsonDecode(responseBody) as Map<String, dynamic>;

      log('API response: $res');

      if (res['success'] == true) {
        // globals.orderReference = res['reference']; // Uncomment if needed
        return true;
      }

      return false;
    } catch (e) {
      log('Error in createAboutOrder: $e');
      throw Exception('Failed to update order description: $e');
    }
  }

}
