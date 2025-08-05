import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/package_controller.dart';

import 'package:wpw/Controllers/order_controller.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  OrderController orderController = OrderController();
  dynamic orders;
  int selectedIndex = -1;

  Future<void> fetchOrders() async {
    final ordersTmp = await orderController.getOrderList();
    setState(() {
      orders = ordersTmp;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  @override
  Widget build(BuildContext context) {
    final packageController =
        Provider.of<PackageController>(context, listen: false);
    return BottomAppBar(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = 0;
                });
                packageController.setShowAll(false);

                Navigator.of(context)
                    .pushNamedAndRemoveUntil('/home', (route) => false);
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/images/home.svg',
                    color: Colors.black,
                  ),
                  Text(
                    Platform.isIOS ? 'Home' : 'Home'.toUpperCase(),
                    style: Platform.isIOS
                        ? const TextStyle(fontSize: 10)
                        : TextStyle(
                            fontSize: 10,
                            // fontFamily: 'ArialBold',
                            fontWeight: selectedIndex == 0
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                  )
                ],
              ),
            ),
            // if (Platform.isAndroid && orders != null)
            const VerticalDivider(
              color: Colors.black,
              width: 1,
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = 1;
                });
                if (ModalRoute.of(context)?.settings.name != '/profile') {
                  Navigator.pushNamed(context, '/profile');
                }
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/images/user.svg',
                    color: Colors.black,
                  ),
                  Text(
                    Platform.isIOS ? 'Profile' : 'Profile'.toUpperCase(),
                    style: Platform.isIOS
                        ? const TextStyle(fontSize: 10)
                        : TextStyle(
                            fontSize: 10,
                            // fontFamily: 'ArialBold',
                            fontWeight: selectedIndex == 1
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                  )
                ],
              ),
            ),
            // if (Platform.isAndroid && orders != null)
            const VerticalDivider(
              color: Colors.black,
              width: 1,
            ),
            // if (orders != null)
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = 2;
                });
                // if (ModalRoute.of(context)?.settings.name != '/profile') {
                Navigator.pushNamed(context, '/profile',
                    arguments: {'index': 0});
                // }
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/images/map-pin.svg',
                    color: Colors.black,
                  ),
                  Text(
                    Platform.isIOS ? 'Tracking' : 'Tracking'.toUpperCase(),
                    style: Platform.isIOS
                        ? const TextStyle(fontSize: 10)
                        : TextStyle(
                            fontSize: 10,
                            // fontFamily: 'ArialBold',
                            fontWeight: selectedIndex == 2
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                  )
                ],
              ),
            ),
            // if (Platform.isAndroid && orders != null)
            const VerticalDivider(
              color: Colors.black,
              width: 1,
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = 3;
                });
                if (ModalRoute.of(context)?.settings.name != '/contact-us') {
                  Navigator.pushNamed(context, '/contact-us');
                }
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    'assets/images/phone.svg',
                    color: Colors.black,
                  ),
                  Text(
                    Platform.isIOS ? 'Contact' : 'Contact'.toUpperCase(),
                    style: Platform.isIOS
                        ? const TextStyle(fontSize: 10)
                        : TextStyle(
                            fontSize: 10,
                            // fontFamily: 'ArialBold',
                            fontWeight: selectedIndex == 3
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
