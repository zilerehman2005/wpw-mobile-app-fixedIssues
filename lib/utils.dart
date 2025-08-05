import 'dart:convert';
import 'dart:ui';

import 'package:wpw/styles.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
class Utils {
  static String formatString(String input) {
    return input
        .toLowerCase()
        .replaceAll(RegExp(r'[(),.:]'), '')
        .replaceAll(' ', '-');
  }

  static String capitalize(String input) {
    return "${input[0].toUpperCase()}${input.substring(1)}";
  }

  List<Map<String, Color>> loadColors(String jsonString) {
    Styles styles = Styles();
    List<Map<String, dynamic>> decodedData = List<Map<String, dynamic>>.from(jsonDecode(jsonString));

    return decodedData.map((map) {
      return map.map((key, value) => MapEntry(key, styles.hexToColor(value)));
    }).toList();
  }
}




/// Helper function to get the user's current location and address.
/// Returns a [Map] containing the [Position] and address [String].
Future<Map<String, dynamic>> getUserLocationWithAddress() async {
  // Check if location services are enabled
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw Exception('Location services are disabled.');
  }

  // Check and request location permission
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw Exception('Location permission denied.');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    throw Exception('Location permission permanently denied.');
  }

  // Get the current position
  try {
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Get the address from coordinates
    String address = await getAddressFromLatLong(position.latitude, position.longitude);

    return {
      'position': position,
      'address': address,
    };
  } catch (e) {
    throw Exception('Error fetching location or address: $e');
  }
}
Future<String> getAddressFromLatLong(double latitude, double longitude) async {
  try {
    List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);
    if (placemarks.isNotEmpty) {
      Placemark place = placemarks.first;
      return [
        place.street,
        place.locality,
        place.administrativeArea,
        place.country,
        place.postalCode,
      ].where((element) => element != null && element.isNotEmpty).join(', ');
    } else {
      throw Exception('No address found for the given coordinates.');
    }
  } catch (e) {
    throw Exception('Error fetching address: $e');
  }
}