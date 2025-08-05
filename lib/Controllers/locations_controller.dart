import 'dart:convert';

import 'package:wpw/Services/localization_service.dart';
import 'package:http/http.dart' as http;
import 'package:wpw/Services/preference_service.dart';

class LocationsController {
  LocalizationService localizationService = LocalizationService();
  PreferenceService preferenceService = PreferenceService();

  Future<Map<String, dynamic>> getUserCurrentLocation() async {
    final userLocation = await localizationService.getCurrentLocation();
    return userLocation;
  }

  Future<List<String>> getAddressPredictions(String searchText) async {
    if (searchText.isEmpty) return [];

    final url =
        Uri.parse('https://maps.googleapis.com/maps/api/place/autocomplete/json'
            '?input=${Uri.encodeComponent(searchText)}'
            //'&types=address'
            '&components=country:ae'
            '&key=AIzaSyDqzlUbU7SbdgyU1wACgm8YtS2Ar4QrsfE');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);

        if (json['status'] == 'OK') {
          final predictions = (json['predictions'] as List)
              .map((prediction) => prediction['description'] as String)
              .toList();
          return predictions;
        }
      }
      return [];
    } catch (e) {
      print('Error fetching address predictions: $e');
      return [];
    }
  }

  Future<Map<String, dynamic>> checkIfAddresIsInDubai(String address) async {
    List<String> authorizedLocation = ['Dubai'];
    if (address == '') {
      return {'success': false};
    }

    final url = Uri.parse('https://maps.googleapis.com/maps/api/geocode/json'
        '?address=${Uri.encodeComponent(address)}'
        '&key=AIzaSyDqzlUbU7SbdgyU1wACgm8YtS2Ar4QrsfE');

    try {
      final response = await http.get(url);

      bool res = false;

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);

        if (json['status'] != 'OK') {
          return {'success': false};
        } else {
          for (int i = 0;
              i < json['results'][0]['address_components'].length;
              i++) {
            if (authorizedLocation.contains(
                json['results'][0]['address_components'][i]['short_name'])) {
              res = true;
              break;
            }
          }

          if (res == true) {
            List<String> areas = [];
            for (int i = 0;
                i < json['results'][0]['address_components'].length;
                i++) {
              bool exists = ['sublocality', 'neighborhood'].any((element) =>
                  json['results'][0]['address_components'][i]['types']
                      .contains(element));
              if (exists) {
                areas.add(
                    json['results'][0]['address_components'][i]['long_name']);
              }
            }

            return {'success': true, 'areas': areas};
          } else {
            return {'success': false};
          }
        }
      }
      return {'success': false};
    } catch (e) {
      print('Error fetching address predictions: $e');
      return {'success': false};
    }
  }

  Future<void> setUserLocation(String address) async {
    await preferenceService.saveData('string', 'userLocation', address);
  }

  Future<String?> getUserPreferenceLocation() async {
    // dynamic location =
    //     await preferenceService.getData('string', 'userLocation');
    dynamic location = {
      "latitude": 25.204849,
      "longitude": 55.270783,
      "isocode": "AE",
      "address": "Sheikh Zayed Road",
      "country": "United Arab Emirates"
    };
    if (location != null) {
      return location;
    }

    return null;
  }

  Future<List<Map<String, dynamic>>> getCityList() async {
    return await localizationService.getLocationList();
  }
}
