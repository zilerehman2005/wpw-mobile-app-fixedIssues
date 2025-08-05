import 'dart:io';

import 'package:flutter/material.dart';
import 'package:wpw/Views/Components/billings.dart';
import 'package:wpw/Views/Components/bottom_navigation.dart';
import 'package:wpw/Views/Components/menu.dart';
import 'package:wpw/Views/Components/orders.dart';
import 'package:wpw/Views/Components/profile_details.dart';
import 'package:wpw/Views/Components/settings.dart';

import '../Components/inquiries.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> with SingleTickerProviderStateMixin {
  int selectedIndex = 0;
  final List<String> tabs = [
    "Orders",
    "Inquiries",
    "Details",
    "Billings",
    "Settings"
  ];
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is Map<String, dynamic>) {
        setState(() {
          selectedIndex = args['index'];
          _tabController.animateTo(selectedIndex);
        });
      }
    });

    _tabController = TabController(length: 5, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose(); // Dispose the controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return SafeArea(
          child: Scaffold(
        appBar: AppBar(title: const Text('My Profile'), actions: [
          Builder(
            builder: (context) => IconButton(
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
              icon: const Icon(Icons.menu),
            ),
          )
        ]),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
            child: Column(
              children: [
                Center(
                    child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: Platform.isAndroid ? 25 : 2, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    // Background of the tab bar
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      // mainAxisSize: MainAxisSize.min,
                      children: List.generate(tabs.length, (index) {
                        return Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 14),
                                decoration: BoxDecoration(
                                  color: selectedIndex == index
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: selectedIndex == index
                                      ? [
                                          BoxShadow(
                                            color:
                                                Colors.black.withOpacity(0.1),
                                            // Soft shadow
                                            blurRadius: 4,
                                            // Slight blur
                                            spreadRadius: 1,
                                            // Small spread
                                            offset: const Offset(0,
                                                2), // Moves the shadow down slightly
                                          ),
                                        ]
                                      : [],
                                ),
                                child: Text(
                                  tabs[index],
                                  style: TextStyle(
                                    fontWeight: selectedIndex == index
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                            if (index <
                                tabs.length -
                                    1) // Add dividers except after the last tab
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: Text("|",
                                    style: TextStyle(color: Colors.black38)),
                              ),
                          ],
                        );
                      }),
                    ),
                  ),
                )),
                const SizedBox(
                  height: 30,
                ),
                if (selectedIndex == 0) const Orders(),
                if (selectedIndex == 1) const Inquiries(),
                if (selectedIndex == 2) const ProfileDetails(),
                if (selectedIndex == 3) const Billings(),
                if (selectedIndex == 4) const Settings()
              ],
            ),
          ),
        ),
        endDrawer: const Menu(),
        bottomNavigationBar: const BottomNavigation(),
      ));
    } else {
      return SafeArea(
          child: Scaffold(
        appBar: AppBar(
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
          centerTitle: true,
          title: const Text(
            'My Profile',
            style: TextStyle(
              fontFamily: 'PoppinsBold',
            ),
          ),
          bottom: TabBar(
            controller: _tabController,
            indicatorColor: Colors.black,
            indicatorWeight: 1,
            indicatorSize: TabBarIndicatorSize.label,
            padding: EdgeInsets.symmetric(horizontal: 30),
            tabAlignment: TabAlignment.start,
            isScrollable: true,
            labelColor: Colors.black,
            labelStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'PoppinsBold'),
            dividerColor: Colors.transparent,
            tabs: [
              Tab(text: 'MY ORDERS'),
              Tab(text: 'INQUIRIES'),
              Tab(text: 'PROFILE DETAILS'),
              Tab(text: 'BILLINGS'),
              Tab(text: 'NOTIFICATION SETTINGS'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.fromLTRB(15, 40, 15, 0),
                child: Orders(),
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.fromLTRB(15, 25, 15, 0),
                child: Inquiries(),
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.fromLTRB(15, 25, 15, 0),
                child: ProfileDetails(),
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.fromLTRB(15, 25, 15, 0),
                child: Billings(),
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.fromLTRB(15, 25, 15, 0),
                child: Settings(),
              ),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigation(),
        endDrawer: Menu(),
      ));
    }
  }
}
