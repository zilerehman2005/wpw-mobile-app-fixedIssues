import 'dart:io';
import 'package:wpw/Models/Inquiry.dart';
import 'package:wpw/Models/Order.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/Services/order_service.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/globals.dart' as globals;

class OrderController {
  ApiService apiService = ApiService();
  OrderService orderService = OrderService();
  PreferenceService preferenceService = PreferenceService();

  Future<bool> updateOrderDescription(
      int orderId, String about, List<File> mediaFiles) async {
    return await apiService.updateOrderDescription(orderId, mediaFiles);
  }

  Future<bool> createEstimateOnlyOrder() async {
    bool result = await orderService.createEstimateOnlyOrder({
      'size': globals.apartmentSize.toString(),
      'startDate': globals.startDate,
      'description': globals.description,
    }, globals.permitFiles, globals.mediaFiles);
    return result;
  }

  Future<bool> createAboutOrder(
      {required String orderId,
      required String description,
      required List<File> images}) async {
    bool result = await orderService.createAboutOrder(
        orderId: orderId, images: images, description: description);
    return result;
  }

  Future<List<dynamic>> getOrderHistory(int orderId) async {
    Map<String, dynamic> response = await apiService.getOrderHistory(orderId);
    if (response['success'] == true) {
      return response['statuses'];
    }

    return [];
  }

  Future<bool> setupEstimate(double apartmentSize, String lightColored,
      dynamic numberOfBedrooms, String startDate) async {
    try {
      //await apiService.getEstimate();
      //await apiService.getColorPalette();
      await preferenceService.saveData('int', 'serviceId', globals.serviceId);
      await preferenceService.saveData(
          'double', 'apartmentSize', apartmentSize);
      await preferenceService.saveData(
          'string', 'numberOfBedrooms', numberOfBedrooms.toString());
      await preferenceService.saveData('string', 'startDate', startDate);
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<void> cleanupOrderPreference() async {
    await preferenceService.deleteData('estimation');
    await preferenceService.deleteData('service');
    await preferenceService.deleteData('apartmentSize');
    await preferenceService.deleteData('serviceType');
    await preferenceService.deleteData('paintCeiling');
    await preferenceService.deleteData('isEmpty');
    await preferenceService.deleteData('wallRemainLight');
    await preferenceService.deleteData('unit');
    await preferenceService.deleteData('locationAreas');
    await preferenceService.deleteData('startDate');
    await preferenceService.deleteData('numberOfBedrooms');
    await preferenceService.deleteData('entryColors');
    await preferenceService.deleteData('intermediateColors');
    await preferenceService.deleteData('premiumColors');
  }

  Future<List<Order>?> getOrderList() async {
    dynamic orders = await orderService.getAllOrders();
    if (orders != null) {
      return orders;
    }

    return null;
  }

  Future<List<Inquiry>?> getOrderInquiry() async {
    dynamic inquiry = await orderService.getAllInquiries();
    if (inquiry != null) {
      return inquiry;
    }

    return null;
  }
}
