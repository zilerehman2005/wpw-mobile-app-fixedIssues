import 'dart:io';

import 'package:wpw/Controllers/auth_controller.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/Services/stripe_service.dart';
import 'package:wpw/Services/user_service.dart';

class StripeController {
  StripeService stripeService = StripeService();
  UserService userService = UserService();
  AuthController authController = AuthController();
  PreferenceService preferenceService = PreferenceService();

  Future<Map<String, dynamic>> initPayment(String name, dynamic packagePrice) async {
    String token = await preferenceService.getData('string', 'token');
    final user = await authController.getUser();
    dynamic paymentIntent;
    dynamic ephemeralKey;
    dynamic customer;
    if (user['stripe_customer_id'] == null) {
      customer =
          await stripeService.createCustomer(user['email'], name);
      await userService.updateUser({
        'name': name,
        'phone': user['phone'],
        'id_lang': 1,
        'id_location': 1,
        'signup_source': Platform.isIOS ? 'iphone' : 'android',
        'stripe_customer_id': customer['id'],
      }, user['id'], token);
      paymentIntent = await stripeService.createPaymentIntent(
          (packagePrice * 100).toInt(),
          customer['id'],
          customer['invoice_settings']['default_payment_method'] ?? '');
      ephemeralKey = await stripeService.createEphemeralKey(customer['id']);
    } else {
      final stripeCustomer =
          await stripeService.getCustomer(user['stripe_customer_id']);
      paymentIntent = await stripeService.createPaymentIntent(
          (packagePrice * 100).toInt(),
          user['stripe_customer_id'],
          stripeCustomer['invoice_settings']['default_payment_method'] ?? '');
      ephemeralKey =
          await stripeService.createEphemeralKey(user['stripe_customer_id']);
    }

    return {
      'paymentIntentId': paymentIntent['id'],
      'paymentIntent': paymentIntent['client_secret'],
      'ephemeralKey': ephemeralKey['secret'],
      'customer': user['stripe_customer_id'] ?? customer['id']
    };
  }

  Future<List<dynamic>> getCustomerCards() async {
    final user = await authController.getUser();
    String token = await preferenceService.getData('string', 'token');
    if (user['stripe_customer_id'] == null) {
      dynamic customer =
          await stripeService.createCustomer(user['email'], user['name']);
      await userService.updateUser({
        'name': user['name'],
        'phone': user['phone'],
        'id_lang': 1,
        'id_location': 1,
        'signup_source': Platform.isIOS ? 'iphone' : 'android',
        'stripe_customer_id': customer['id'],
      }, user['id'], token);
      final res = await stripeService.getAllCards(customer['id']);
      return res['data'];
    } else {
      final res = await stripeService.getAllCards(user['stripe_customer_id']);
      return res['data'];
    }
  }

  Future<Map<String, dynamic>> getCustomer() async {
    final user = await authController.getUser();
    return stripeService.getCustomer(user['stripe_customer_id']);
  }

  Future<Map<String, dynamic>> getCustomerCharges() async {
    final user = await authController.getUser();
    return stripeService.getCustomerCharge(user['stripe_customer_id']);
  }
}
