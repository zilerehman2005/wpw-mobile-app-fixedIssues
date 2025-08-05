import 'dart:io';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:wpw/Controllers/locations_controller.dart';

class LocationMap extends StatefulWidget {
  const LocationMap({super.key});

  @override
  State<LocationMap> createState() => _LocationState();
}

class _LocationState extends State<LocationMap> {
  late GoogleMapController _controller;
  LocationsController locationsController = LocationsController();
  LatLng _defaultLocation = const LatLng(25.0657, 55.1713);
  BitmapDescriptor? _customIcon;
  bool allowed = true;
  String address = '';
  String isocode = '';

  @override
  void initState() {
    super.initState();
    getUserCurrentLocation();
    _loadCustomMarker();
  }

  Future<void> getUserCurrentLocation() async {
    final userLocation = await locationsController.getUserCurrentLocation();
    setState(() {
      _defaultLocation =
          LatLng(userLocation['latitude']!, userLocation['longitude']!);
      isocode = userLocation['isocode'];
      address = userLocation['address'];
    });

    _controller.animateCamera(CameraUpdate.newLatLng(_defaultLocation));
  }

  Future<void> _loadCustomMarker() async {
    final BitmapDescriptor customIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(60, 64)),
      "assets/images/pin.png",
    );

    setState(() {
      _customIcon = customIcon;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: Platform.isIOS
          ? AppBar(
              title: const Text('Location'),
              leading: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back_ios)),
            )
          : null,
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _defaultLocation,
              zoom: 13.0,
            ),
            markers: {
              Marker(
                markerId: const MarkerId("selected-location"),
                position: _defaultLocation,
                icon: _customIcon!,
              ),
            },
            onMapCreated: (GoogleMapController controller) {
              _controller = controller;
            },
          ),

          // 🔹 Bottom Sheet for Buttons
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                gradient: LinearGradient(
                  colors: [Color(0x00FFFFFF), Colors.white],
                  stops: [0, 0.15],
                  begin: AlignmentDirectional(0, -1),
                  end: AlignmentDirectional(0, 1),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    "Where do you want your service?",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 5),
                  if (!allowed)
                    const Text(
                      "We are currently only serving in Dubai area",
                      style: TextStyle(color: Colors.black),
                    ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      getUserCurrentLocation();
                      if (isocode != 'AE') {
                        setState(() {
                          allowed = false;
                        });
                      } else {
                        Navigator.pushNamed(context, '/register');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        )),
                    child: Text(
                      Platform.isIOS
                          ? 'At My Current Location'
                          : 'AT MY CURRENT LOCATION',
                      style: Platform.isAndroid
                          ? const TextStyle(fontFamily: 'ArialBold')
                          : null,
                    ),
                  ),
                  const SizedBox(height: 20),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/manual-location');
                    },
                    style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        minimumSize: Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        )),
                    child: Text(
                      Platform.isIOS
                          ? "I'll Enter My Location Manually"
                          : "I'LL ENTER MY LOCATION MANUALLY",
                      style: Platform.isAndroid
                          ? const TextStyle(fontFamily: 'ArialBold')
                          : null,
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    ));
  }
}
