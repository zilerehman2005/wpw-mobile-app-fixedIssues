import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Services/preference_service.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  PreferenceService preferenceService = PreferenceService();

  @override
  Widget build(BuildContext context) {
    final packageController =
        Provider.of<PackageController>(context, listen: false);
    return DecoratedBox(
      decoration: const BoxDecoration(color: Colors.white),
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (Platform.isIOS)
                Builder(
                  builder: (context) => IconButton(
                    onPressed: () {
                      Scaffold.of(context).closeEndDrawer();
                    },
                    icon: const Icon(Icons.arrow_back_ios),
                  ),
                )
              else
                const SizedBox(),
              if (Platform.isIOS)
                const Text(
                  'We Paint Well',
                  style: TextStyle(fontSize: 22),
                ),
              if (Platform.isIOS)
                const Text(
                  'test',
                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),
              if (Platform.isAndroid)
                Builder(
                  builder: (context) => IconButton(
                    onPressed: () {
                      Scaffold.of(context).closeEndDrawer();
                    },
                    icon: const Icon(Icons.cancel_outlined),
                  ),
                )
            ],
          ),
          Positioned(
              bottom: Platform.isIOS
                  ? MediaQuery.of(context).size.shortestSide > 600
                      ? -500
                      : -15
                  : MediaQuery.of(context).size.shortestSide > 600
                      ? -500
                      : -75,
              left: 0,
              right: 0,
              child: SvgPicture.asset(
                'assets/images/bg-menu.svg',
                width: MediaQuery.of(context).size.width,
              )),
          Column(
            children: [
              // Header/logo section (outside scroll, always at top)
              if (Platform.isAndroid)
                Column(
                  children: [
                    const SizedBox(height: 40),
                    SvgPicture.asset('assets/images/logo.svg'),
                    const SizedBox(height: 100),
                  ],
                ),
              if (Platform.isIOS) const SizedBox(height: 70),

              // Scrollable menu section
              Expanded(
                child: Container(
                  // color: Colors.white, // Set your desired background color here
                  margin: const EdgeInsets.only(top: 30), // Add top margin

                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        GestureDetector(
                          onTap: () {
                            packageController.setShowAll(true);
                            if (ModalRoute.of(context)?.settings.name !=
                                '/home') {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                  '/home', (route) => false);
                            } else {
                              Scaffold.of(context).closeEndDrawer();
                            }
                          },
                          child: Platform.isIOS
                              ? const Text(
                                  'Services',
                                  style: TextStyle(fontSize: 20),
                                  textAlign: TextAlign.center,
                                )
                              : Text(
                                  'Services'.toUpperCase(),
                                  style: const TextStyle(
                                      fontSize: 20, fontFamily: 'PoppinsBold'),
                                  textAlign: TextAlign.center,
                                ),
                        ),
                        const SizedBox(
                          height: 35,
                        ),
                        GestureDetector(
                          onTap: () {
                            if (ModalRoute.of(context)?.settings.name !=
                                '/about-us') {
                              Navigator.pushNamed(context, '/about-us');
                            }
                          },
                          child: Platform.isIOS
                              ? const Text(
                                  'About Us',
                                  style: TextStyle(fontSize: 20),
                                  textAlign: TextAlign.center,
                                )
                              : Text(
                                  'About Us'.toUpperCase(),
                                  style: const TextStyle(
                                      fontSize: 20, fontFamily: 'PoppinsBold'),
                                  textAlign: TextAlign.center,
                                ),
                        ),
                        const SizedBox(
                          height: 35,
                        ),
                        GestureDetector(
                          onTap: () {
                            if (ModalRoute.of(context)?.settings.name !=
                                '/our-promise') {
                              Navigator.pushNamed(context, '/our-promise');
                            }
                          },
                          child: Platform.isIOS
                              ? const Text(
                                  'Our Promise',
                                  style: TextStyle(fontSize: 20),
                                  textAlign: TextAlign.center,
                                )
                              : Text(
                                  'Our Promise'.toUpperCase(),
                                  style: const TextStyle(
                                      fontSize: 20, fontFamily: 'PoppinsBold'),
                                  textAlign: TextAlign.center,
                                ),
                        ),
                        const SizedBox(
                          height: 35,
                        ),
                        GestureDetector(
                          onTap: () {
                            if (ModalRoute.of(context)?.settings.name !=
                                '/privacy-policy') {
                              Navigator.pushNamed(context, '/privacy-policy');
                            }
                          },
                          child: Platform.isIOS
                              ? const Text(
                                  'Privacy Policy',
                                  style: TextStyle(fontSize: 20),
                                  textAlign: TextAlign.center,
                                )
                              : Text(
                                  'Privacy Policy'.toUpperCase(),
                                  style: const TextStyle(
                                      fontSize: 20, fontFamily: 'PoppinsBold'),
                                  textAlign: TextAlign.center,
                                ),
                        ),
                        const SizedBox(
                          height: 35,
                        ),
                        GestureDetector(
                          onTap: () {
                            if (ModalRoute.of(context)?.settings.name !=
                                '/terms-of-use') {
                              Navigator.pushNamed(context, '/terms-of-use');
                            }
                          },
                          child: Platform.isIOS
                              ? const Text(
                                  'Terms Of Use',
                                  style: TextStyle(fontSize: 20),
                                  textAlign: TextAlign.center,
                                )
                              : Text(
                                  'Terms of use'.toUpperCase(),
                                  style: const TextStyle(
                                      fontSize: 20, fontFamily: 'PoppinsBold'),
                                  textAlign: TextAlign.center,
                                ),
                        ),
                        const SizedBox(
                          height: 35,
                        ),
                        GestureDetector(
                          onTap: () {
                            if (ModalRoute.of(context)?.settings.name !=
                                '/refund-policy') {
                              Navigator.pushNamed(context, '/refund-policy');
                            }
                          },
                          child: Platform.isIOS
                              ? const Text(
                                  'Return Policy',
                                  style: TextStyle(fontSize: 20),
                                  textAlign: TextAlign.center,
                                )
                              : Text(
                                  'Return Policy'.toUpperCase(),
                                  style: const TextStyle(
                                      fontSize: 20, fontFamily: 'PoppinsBold'),
                                  textAlign: TextAlign.center,
                                ),
                        ),
                        const SizedBox(
                          height: 35,
                        ),
                        GestureDetector(
                          onTap: () {
                            if (ModalRoute.of(context)?.settings.name !=
                                '/faq') {
                              Navigator.pushNamed(context, '/faq');
                            }
                          },
                          child: Platform.isIOS
                              ? const Text(
                                  'FAQ',
                                  style: TextStyle(fontSize: 20),
                                  textAlign: TextAlign.center,
                                )
                              : Text(
                                  'FAQ'.toUpperCase(),
                                  style: const TextStyle(
                                      fontSize: 20, fontFamily: 'PoppinsBold'),
                                  textAlign: TextAlign.center,
                                ),
                        ),
                        const SizedBox(
                          height: 35,
                        ),
                        GestureDetector(
                          onTap: () async {
                            await preferenceService.removeAllData();
                            Navigator.of(context).pushNamedAndRemoveUntil(
                                '/login', (route) => false);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Platform.isIOS
                                  ? const Text(
                                      'Sign Out',
                                      style: TextStyle(fontSize: 20),
                                      textAlign: TextAlign.center,
                                    )
                                  : Text(
                                      'Sign Out'.toUpperCase(),
                                      style: const TextStyle(
                                          fontSize: 20,
                                          fontFamily: 'PoppinsBold'),
                                      textAlign: TextAlign.center,
                                    ),
                              const SizedBox(
                                width: 10,
                              ),
                              SvgPicture.asset(
                                'assets/images/log-out.svg',
                                width: 24,
                                height: 24,
                              )
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 35,
                        ),
                        const Text(
                          'Follow Us on Social',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (Platform.isIOS)
                              SvgPicture.asset(
                                'assets/images/facebook.svg',
                                width: 60,
                                height: 60,
                              ),
                            if (Platform.isAndroid)
                              SvgPicture.asset(
                                'assets/images/instagram-android.svg',
                                width: 36,
                                height: 36,
                              ),
                            const SizedBox(
                              width: 10,
                            ),
                            if (Platform.isIOS)
                              SvgPicture.asset(
                                'assets/images/instagram.svg',
                                width: 60,
                                height: 60,
                              ),
                            if (Platform.isAndroid)
                              SvgPicture.asset(
                                'assets/images/facebook-android.svg',
                                width: 36,
                                height: 36,
                              ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
