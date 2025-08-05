import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:wpw/Controllers/auth_controller.dart';
import 'package:wpw/Controllers/locations_controller.dart';
import 'package:wpw/styles.dart';

class GettingStarted extends StatefulWidget {
  const GettingStarted({super.key});

  @override
  State<GettingStarted> createState() => _GettingStartedState();
}

double hp(BuildContext context, double height) {
  double percent = height / 852;
  return MediaQuery.of(context).size.height * percent;
}

double wp(BuildContext context, double width) {
  double percent = width / 402;

  return MediaQuery.of(context).size.width * percent;
}

class _GettingStartedState extends State<GettingStarted> {
  LocationsController locationsController = LocationsController();
  AuthController authController = AuthController();
  int _currentIndex = 0;

  final List<Map<String, dynamic>> introScreens = [
    {
      "color": Color(0xffFCC954),
      "title": "Discover the Perfect\nPainting Solution for Your\nSpace",
      "image": "assets/images/first-slide.svg",
    },
    {
      "color": Color(0xffE08DA0),
      "title": "Get Quotes Instantly\nOn All Your Painting\nJobs in Dubai",
      "image": "assets/images/second-slide.svg",
    },
    {
      "color": Color(0xff78A9B2),
      "title": "Be Matched With Our\nTeam of Experienced\nPainters",
      "image": "assets/images/third-slide.svg",
    },
    {
      "color": Color(0xff5EA2EF),
      "title": "Pay Online and Track\nYour Job's Progress in\nReal Time",
      "image": "assets/images/fourth-slide.svg",
    },
  ];

  @override
  void initState() {
    super.initState();
    getUserLocation();
  }

  Future<void> getUserLocation() async {
    bool connected = await authController.checkIfUserIsConnected();
    if (connected) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: double.infinity,
              // Ensures full-screen height
              autoPlay: true,
              enlargeCenterPage: false,
              viewportFraction: 1.0,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
            items: introScreens.map((screen) {
              bool isFirstSlide = introScreens.indexOf(screen) == 0;
              return Container(
                width: MediaQuery.of(context).size.width,
                height: double.infinity, // Ensures full height
                color: screen["color"], // Full background color
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      Platform.isIOS
                          ? screen["title"]
                          : screen["title"].toUpperCase(),
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: hp(context, 20),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    // if (!isFirstSlide)
                    SizedBox(
                        height:
                            hp(context, 40)), // Add space for non-first slides
                    SvgPicture.asset(
                      screen["image"],
                      width: hp(context, 250),
                      height: hp(context, 250),
                      fit: BoxFit.contain,
                    ),
                    // SizedBox(height: hp(context, 20)),
                  ],
                ),
              );
            }).toList(),
          ),
          Positioned(
            top: hp(context, 50),
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              'assets/images/logo.svg',
              width: wp(context, 130),
              height: hp(context, 77),
            ),
          ),
          Positioned(
            bottom: hp(context, 200),
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: introScreens.asMap().entries.map((entry) {
                  return Container(
                    width: hp(context, 12),
                    height: hp(context, 12),
                    margin: EdgeInsets.symmetric(horizontal: hp(context, 10)),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Colors.black, width: 2), // Outline for dots
                      color: _currentIndex == entry.key
                          ? Colors.black
                          : Colors.transparent, // Fill active dot
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          Positioned(
            bottom: hp(context, 40),
            left: 25,
            right: 25,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: hp(context, 50),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/set-location');
                    },
                    style: Styles.iOSButtonStyle.copyWith(
                      padding: MaterialStateProperty.all<EdgeInsets>(
                        const EdgeInsets.symmetric(
                            vertical: 0), // Remove extra vertical padding
                      ),
                    ),
                    child: Text(
                      Platform.isIOS ? 'Get Started' : 'GET STARTED',
                      style: Platform.isAndroid
                          ? TextStyle(
                              fontFamily: 'ArialBold',
                              fontSize: hp(context, 16), // Adjust as needed
                            )
                          : TextStyle(
                              fontSize: hp(context, 16), // Adjust as needed
                            ),
                    ),
                  ),
                ),
                SizedBox(height: hp(context, 20)),
                SizedBox(
                  height: hp(context, 50),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/login');
                    },
                    style: Styles.iOSBorderedButtonStyle.copyWith(
                      padding: MaterialStateProperty.all<EdgeInsets>(
                        const EdgeInsets.symmetric(
                            vertical: 0), // Remove extra vertical padding
                      ),
                    ),
                    child: Text(
                      Platform.isIOS ? 'Log In' : 'LOG IN',
                      style: Platform.isAndroid
                          ? TextStyle(
                              fontFamily: 'ArialBold',
                              fontSize: hp(context, 16),
                            )
                          : TextStyle(
                              fontSize: hp(context, 16), // Adjust as needed
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
