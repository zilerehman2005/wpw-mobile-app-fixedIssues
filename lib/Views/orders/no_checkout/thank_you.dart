import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:wpw/Views/Components/bottom_navigation.dart';
import 'package:wpw/Views/Components/menu.dart';
import 'package:wpw/globals.dart' as globals;

class ThankYou extends StatelessWidget {
  const ThankYou({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            leading: IconButton(
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
                },
                icon: const Icon(Icons.arrow_back_ios)),
            title: const Text('Inquire'),
            actions: [
              Builder(
                builder: (context) => IconButton(
                  onPressed: () {
                    Scaffold.of(context).openEndDrawer();
                  },
                  icon: const Icon(Icons.menu),
                ),
              )
            ]),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(
                  height: 20,
                ),
                if (Platform.isIOS)
                  const Text(
                    'Thank you for submitting your request',
                    style: TextStyle(fontSize: 24, fontFamily: 'SFProHeavy'),
                    textAlign: TextAlign.center,
                  ),
                if (Platform.isAndroid)
                  Text(
                    'Thank you for submitting your request'.toUpperCase(),
                    style: const TextStyle(fontSize: 24, fontFamily: 'PoppinsBold'),
                    textAlign: TextAlign.center,
                  ),
                const SizedBox(
                  height: 30,
                ),
                const Text(
                  'INQUIRY NUMBER:',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20),
                ),
                Text(
                  globals.orderReference ?? '',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 36),
                ),
                const SizedBox(
                  height: 30,
                ),
                const Text(
                  'We’ll review it and get back to you soon.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(
                  height: 30,
                ),
                const Text(
                  'If we need more details, we’ll reach out and then follow up with an estimated timeline and cost for this service!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(
                  height: 25,
                ),
                SvgPicture.asset(
                  'assets/images/thank_you_2.svg',
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: const BottomNavigation(),
        endDrawer: const Menu(),
      ),
    );
  }
}
