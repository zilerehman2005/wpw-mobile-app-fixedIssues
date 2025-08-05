import 'dart:convert';
import 'dart:io';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:wpw/Controllers/auth_controller.dart';
import 'package:wpw/Controllers/locations_controller.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Controllers/service_controller.dart';
import 'package:wpw/Models/Service.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/Views/Components/home_decorate_container.dart';
import 'package:wpw/Views/Components/menu.dart';
import 'package:wpw/styles.dart';
import 'package:wpw/globals.dart' as globals;

import 'Components/bottom_navigation.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  LocationsController locationsController = LocationsController();
  ServiceController serviceController = ServiceController();
  AuthController authController = AuthController();
  PreferenceService preferenceService = PreferenceService();
  String userLocation = '';
  Styles appStyles = Styles();
  dynamic pendingService;
  late Future<List<Service>?> servicesList;
  int _currentIndex = 0;

  List<Widget> bottomSlides = [
    const HomeDecorateContainer(
        image: 'assets/images/pencil.svg',
        title: 'Exemplary craftsmanship',
        subTitle1: 'Artistry in Every Stroke:',
        subTitle2:
            ' Our passion for painting ensures exceptional results, turning your space into a masterpiece.'),
    const HomeDecorateContainer(
        image: 'assets/images/donate.svg',
        title: 'Customer-Centric Approach',
        subTitle1: 'Your Vision, Our Priority:',
        subTitle2:
            ' Tailored services exceed expectations, bringing your vision to life.'),
    const HomeDecorateContainer(
        image: 'assets/images/delivery.svg',
        title: 'Dependability and Efficiency',
        subTitle1: 'Promptness You Can Rely On:',
        subTitle2:
            ' We deliver precision and professionalism on schedule, every time.'),
    const HomeDecorateContainer(
        image: 'assets/images/star.svg',
        title: 'Honesty and Integrity',
        subTitle1: 'Clear Communication, Transparent Pricing:',
        subTitle2:
            ' Trust built on open communication and fair, upfront pricing.')
  ];

  Future<void> checkPendingService() async {
    final tmp = await preferenceService.getData('string', 'estimation');
    if (tmp != null) {
      setState(() {
        pendingService = tmp;
      });
    }
  }

  Future<void> initData() async {
    bool connected = await authController.checkIfUserIsConnected();
    if (!connected) {
      Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
    }

    dynamic location = await locationsController.getUserPreferenceLocation();
    if (location != null) {
      setState(() {
        userLocation = location;
      });
    } else {
      Navigator.of(context)
          .pushNamedAndRemoveUntil('/set-location', (route) => false);
    }
  }

  @override
  void initState() {
    initData();
    //checkPendingService();
    servicesList = serviceController.getAllServices();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final packageController =
        Provider.of<PackageController>(context, listen: true);
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Platform.isIOS ? const Text('We Paint Well') : null,
        actions: [
          Builder(
            builder: (context) => IconButton(
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
              icon: const Icon(Icons.menu),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (pendingService != null && Platform.isAndroid)
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.black,
                          border: Border.all(
                              color: Colors.black,
                              width: 1,
                              style: BorderStyle.solid),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(15)),
                        ),
                        child: Container(
                          height: 200,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Text(
                                  'HEY THERE,',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w800),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                const Text(
                                  'You haven’t finished your order. Would you like \nto continue?',
                                  style: TextStyle(color: Colors.white),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(
                                  height: 15,
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    await packageController.setResume();
                                    Navigator.pushNamed(
                                        context, '/orders/choose-package');
                                  },
                                  child: const Text(
                                    'YES, CONTINUE',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: 'ArialBold'),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    )
                  ],
                ),
              if (Platform.isIOS)
                const SizedBox(
                  height: 50,
                )
              else
                Column(
                  children: [
                    SvgPicture.asset(
                      'assets/images/logo.svg',
                      width: 130,
                      height: 77,
                    ),
                    const SizedBox(
                      height: 50,
                    )
                  ],
                ),
              //Pending service
              if (pendingService != null && Platform.isIOS)
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: Colors.black,
                              width: 1,
                              style: BorderStyle.solid),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(15)),
                        ),
                        child: Container(
                          height: 147,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                'Hey there, you haven’t finished your order.\n Would you like to continue?',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w800),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(25, 0, 25, 0),
                                child: ElevatedButton(
                                  onPressed: () async {
                                    await packageController.setResume();
                                    Navigator.pushNamed(
                                        context, '/orders/choose-package');
                                  },
                                  style: Styles.iOSButtonStyle,
                                  child: Platform.isIOS
                                      ? const Text('Yes, Continue')
                                      : Text(
                                          'Yes, Continue'.toUpperCase(),
                                          style: const TextStyle(
                                              fontFamily: 'ArialBold'),
                                        ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    )
                  ],
                ),

              Padding(
                padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                child: Platform.isIOS
                    ? const Text(
                        'Discover your painting partner across the UAE, coloring your world with care',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                            fontFamily: 'SFProHeavy'),
                      )
                    : Text(
                        'Discover your painting partner across the UAE, coloring your world with care'
                            .toUpperCase(),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 24),
                      ),
              ),
              const SizedBox(
                height: 25,
              ),
              Text(
                userLocation,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 30,
              ),
              if (Platform.isIOS)
                FutureBuilder<List<Service>?>(
                    future: servicesList,
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        final services = snapshot.data!;
                        List<Service> displayServices =
                            packageController.showAll
                                ? services
                                : services.take(4).toList();
                        return ListView.builder(
                          itemCount: displayServices.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final service = snapshot.data![index];
                            return ListTile(
                              title: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: appStyles.hexToColor(
                                      service.properties['bgColor']),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(15)),
                                ),
                                child: Container(
                                  width: double.infinity,
                                  height: 140,
                                  child: Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          25, 15, 25, 15),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                'SERVICE',
                                                style: TextStyle(fontSize: 12),
                                              ),
                                              Text(
                                                service.name,
                                                style: const TextStyle(
                                                    fontSize: 20,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              const SizedBox(
                                                height: 25,
                                              ),
                                              const Row(
                                                children: [
                                                  Text(
                                                    'Get an estimate',
                                                    style:
                                                        TextStyle(fontSize: 12),
                                                  ),
                                                  Icon(
                                                    Icons
                                                        .arrow_forward_ios_rounded,
                                                    size: 10,
                                                  )
                                                ],
                                              )
                                            ],
                                          ),
                                          Lottie.asset(
                                              'assets/images/${service.id}.json')
                                        ],
                                      )),
                                ),
                              ),
                              onTap: () {
                                packageController.setService(service);
                                packageController.setServiceType('internal');
                                if (service.properties['estimateOnly'] == 0) {
                                  Navigator.pushNamed(context, '/orders/setup')
                                      .then((_) {
                                    //checkPendingService();
                                  });
                                } else {
                                  globals.serviceId = service.id;
                                  Navigator.pushNamed(context,
                                      '/orders/no-checkout/project-information');
                                }
                              },
                            );
                          },
                        );
                      }

                      return const Center(
                        child: SizedBox(
                          height: 50,
                          width: 50,
                          child: CircularProgressIndicator(
                              strokeWidth: 5), // Optional: Adjust thickness
                        ),
                      );
                    })
              else // Android Service List
                FutureBuilder<List<Service>?>(
                  future: servicesList,
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      final services = snapshot.data!;
                      List<Service> displayServices = packageController.showAll
                          ? services
                          : services.take(4).toList();

                      return LayoutBuilder(builder: (context, constraints) {
                        final width = constraints.maxWidth /
                            2; // No spacing reduction needed
                        const desiredHeight = 300.0;
                        final aspectRatio = width / desiredHeight;

                        return Padding(
                          padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                          child: GridView.builder(
                            itemCount: displayServices.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            // Remove all outer padding
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 0,
                              // Remove horizontal spacing
                              mainAxisSpacing: 0,
                              // Remove vertical spacing
                              childAspectRatio: aspectRatio,
                            ),
                            itemBuilder: (context, index) {
                              final service = displayServices[index];
                              return GestureDetector(
                                onTap: () {
                                  packageController.setService(service);
                                  packageController.setServiceType('internal');
                                  if (service.properties['estimateOnly'] == 0) {
                                    Navigator.pushNamed(
                                        context, '/orders/setup');
                                  } else {
                                    globals.serviceId = service.id;
                                    Navigator.pushNamed(context,
                                        '/orders/no-checkout/project-information');
                                  }
                                },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 5),
                                  // Small margin for slight separation
                                  decoration: BoxDecoration(
                                    color: appStyles.hexToColor(
                                        service.properties['bgColor']),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 20, right: 20, top: 20),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Lottie.asset(
                                            'assets/images/${service.id}.json',
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        const Text(
                                          'SERVICE',
                                          style: TextStyle(
                                              fontSize: 10,
                                              color: Colors.black54,
                                              fontFamily: 'PoppinsBold'),
                                        ),
                                        FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            service.name,
                                            style: const TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 15),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Text(
                                              'Get an estimate',
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: Colors.black54,
                                              ),
                                            ),
                                            Icon(
                                              Platform.isIOS
                                                  ? Icons
                                                      .arrow_forward_ios_rounded
                                                  : Icons.arrow_right,
                                              size: Platform.isIOS ? 10 : 30,
                                              color: Colors.black54,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      });
                    }

                    return const Center(
                      child: SizedBox(
                        height: 50,
                        width: 50,
                        child: CircularProgressIndicator(strokeWidth: 5),
                      ),
                    );
                  },
                ),
              const SizedBox(
                height: 50,
              ),
              !packageController.showAll
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: Colors.black,
                              width: 1,
                              style: BorderStyle.solid),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(15)),
                        ),
                        child: Container(
                          height: 147,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                'We have much more to offer',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w800),
                              ),
                              const Text(
                                'View all our services!',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(25, 0, 25, 0),
                                child: ElevatedButton(
                                  onPressed: () {
                                    packageController.setShowAll(true);
                                  },
                                  style: Styles.iOSButtonStyle,
                                  child: Platform.isIOS
                                      ? const Text('All Services')
                                      : Text(
                                          'All Services'.toUpperCase(),
                                          style: const TextStyle(
                                              fontFamily: 'ArialBold'),
                                        ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    )
                  : const SizedBox(
                      height: 0,
                    ),
              const SizedBox(
                height: 25,
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(15, 0, 15, 0),
                child: Text(
                  'Uncover What Draws Customers to Us Every Day',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              //Bottom slider
              CarouselSlider(
                options: CarouselOptions(
                  //autoPlay: true,
                  //aspectRatio: 2.0,
                  enlargeCenterPage: true,
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentIndex =
                          index; // Update the index when page changes
                    });
                  },
                ),
                items: bottomSlides,
              ),
              const SizedBox(
                height: 10,
              ),
              Align(
                alignment: Alignment.center,
                child: AnimatedSmoothIndicator(
                  activeIndex: _currentIndex,
                  count: 4,
                  effect: const WormEffect(
                      dotHeight: 10,
                      dotWidth: 10,
                      activeDotColor: Colors.black,
                      dotColor: Colors.grey),
                ),
              ),
              const SizedBox(
                height: 20,
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNavigation(),
      endDrawer: const Menu(),
    ));
  }
}
