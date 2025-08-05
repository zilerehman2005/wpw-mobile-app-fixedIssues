import 'dart:convert';
import 'dart:io';

import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wpw/globals.dart' as globals;
import 'package:http/http.dart' as http;

class LocalizationService {
  Future<Map<String, dynamic>> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();
    String address = '';
    String country = '';
    String isocode = '';

    if (permission == LocationPermission.denied) {
      await Permission.location.request();

      if (Platform.isIOS) {
        await Permission.locationWhenInUse.request();
      }
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.best,
    );

    List<Placemark> placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);

    if(placemarks.isNotEmpty){
      final place = placemarks.first;
      address = place.street.toString();
      country = place.country.toString();
      isocode = place.isoCountryCode.toString();
    }

    return {
      'latitude' : position.latitude,
      'longitude': position.longitude,
      'isocode': isocode,
      'address': address,
      'country': country,
    };
  }

  Future<List<Map<String, dynamic>>> getLocationList() async {
    final url = Uri.parse('${globals.API_URL}/locations');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        return List<Map<String, dynamic>>.from(data['locations']);
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
}