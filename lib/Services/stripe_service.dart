import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

final logger = Logger();

class StripeService {
  static const String API_URL = 'https://api.stripe.com/v1';
  static const String API_KEY =
      'sk_test_51QQ8VxFM2vWcdhavDpPuHZsPTfBkMmIXLi3iHUrV1290RpdQ9OL2VJS60SinjMMduJdAuVVRaIqE62GTy0s3IHKv002CVy2Wao';

  Future<Map<String, dynamic>> createPaymentIntent(
      dynamic amount, String customer, String paymentMethod) async {
    final String url = '${API_URL}/payment_intents';
    try {
      dynamic data = {
        'amount': amount.toString(),
        'currency': 'aed',
        'automatic_payment_methods[enabled]': 'true',
        'setup_future_usage': 'off_session',
        'customer': customer,
      };

      if (paymentMethod != '') {
        data['payment_method'] = paymentMethod;
      }

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Basic ${base64Encode(utf8.encode('$API_KEY:'))}',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: data,
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        print('Failed to create Payment Intent: ${response.body}');
        throw Exception('Failed to create payment intent');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('Failed to create payment intent');
    }
  }

  Future<Map<String, dynamic>> createCustomer(String email, String name) async {
    const String url = '$API_URL/customers';

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Basic ${base64Encode(utf8.encode('$API_KEY:'))}',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'email': email,
          'name': name,
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        print('Failed to create Customer: ${response.body}');
        throw Exception('Failed to create Customer');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('Failed to create Customer');
    }
  }

  Future<Map<String, dynamic>> createEphemeralKey(String customerId) async {
    const String url = '$API_URL/ephemeral_keys';

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $API_KEY',
          'Stripe-Version': '2023-10-16', // Required!
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'customer': customerId,
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        print('Failed to create ephemeral key: ${response.body}');
        throw Exception('Failed to create ephemeral key');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('Failed to create ephemeral key');
    }
  }

  Future<Map<String, dynamic>> getAllCards(String customerId) async {
    final String url =
        '${API_URL}/customers/${customerId}/payment_methods?type=card';
    logger.i("customerId, $customerId");
    try {
      final response = await http.get(Uri.parse(url), headers: {
        'Authorization': 'Basic ${base64Encode(utf8.encode('$API_KEY:'))}',
        'Content-Type': 'application/x-www-form-urlencoded',
      });

      if (response.statusCode == 200) {
        dynamic res = jsonDecode(response.body) as Map<String, dynamic>;
        logger.i("res, $res");

        return res;
      } else {
        print('Failed to get cards: ${response.body}');
        throw Exception('Failed to get cards');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('Failed to get cards');
    }
  }

  Future<Map<String, dynamic>> createSetupIntent(String customer) async {
    final String url = '${API_URL}/setup_intents';

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Basic ${base64Encode(utf8.encode('$API_KEY:'))}',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'customer': customer,
          'usage': 'off_session',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        print('Failed to create setup intent: ${response.body}');
        throw Exception('Failed to create setup intent');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('Failed to create setup intent');
    }
  }

  Future<Map<String, dynamic>> getCustomer(String customerId) async {
    final String url = '${API_URL}/customers/${customerId}';
    try {
      final response = await http.get(Uri.parse(url), headers: {
        'Authorization': 'Basic ${base64Encode(utf8.encode('$API_KEY:'))}',
        'Content-Type': 'application/x-www-form-urlencoded',
      });

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        print('Failed to get customer: ${response.body}');
        throw Exception('Failed to get customer');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('Failed to get customer');
    }
  }

  Future<bool> updateDefaultPaymentId(
      String customer, String paymentMethodId) async {
    final String url = '${API_URL}/customers/$customer';

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Basic ${base64Encode(utf8.encode('$API_KEY:'))}',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {'invoice_settings[default_payment_method]': paymentMethodId},
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        print('Failed to create Customer: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error: $e');
      return false;
    }
  }

  Future<bool> detachPaymentMethodId(String paymentMethodId) async {
    final String url = '${API_URL}/payment_methods/$paymentMethodId/detach';

    try {
      final response = await http.post(Uri.parse(url), headers: {
        'Authorization': 'Basic ${base64Encode(utf8.encode('$API_KEY:'))}',
        'Content-Type': 'application/x-www-form-urlencoded',
      });

      if (response.statusCode == 200) {
        return true;
      } else {
        print('Failed to remove payment id: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error: $e');
      return false;
    }
  }

  Future<Map<String, dynamic>> getCustomerCharge(String customerId) async {
    final String url =
        '${API_URL}/charges/search?query=customer:"$customerId"&limit=100&status:"succeeded"';
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Basic ${base64Encode(utf8.encode('$API_KEY:'))}',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );

      if (response.statusCode == 200) {
        print(response.body);
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        print('Failed to get customer charge: ${response.body}');
        return {};
        //throw Exception('Failed to get customer');
      }
    } catch (e) {
      print('Error: $e');
      return {};
      //throw Exception('Failed to get customer');
    }
  }
}
