import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wpw/styles.dart';

import 'Components/bottom_navigation.dart';
import 'Components/menu.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        centerTitle: true,
          title: const Text('Privacy Policy'), actions: [
        Builder(
          builder: (context) => IconButton(
            onPressed: () {
              Scaffold.of(context).openEndDrawer();
            },
            icon: const Icon(Icons.menu),
          ),
        )
      ]),
      bottomNavigationBar: const BottomNavigation(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 30,
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(15, 0, 15, 0),
              child: Text(
                "At Wepainwell, we are committed to protecting your privacy. This Privacy Policy explains how we collect, use, and safeguard your personal information. By using our website and services, you agree to the terms of this Privacy Policy.",
                textAlign: TextAlign.center,
              ),
            ),
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  // force minimum height to fit content
                  margin: const EdgeInsets.only(top: 0),
                  child: SvgPicture.asset(
                    'assets/images/pp-bg.svg',
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 150, 15, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Information We Collect:', style: Styles.policyTitleStyle,),
                      const SizedBox(height: 10,),
                      const Text("When you visit our website, we may collect information such as your IP address, browser type, and referring website.\nIf you contact us or request a quote, we may collect your name, email address, phone number, and any other information you provide."),
                      const SizedBox(height: 20,),
                      Text('How We Use Your Information:', style: Styles.policyTitleStyle,),
                      const SizedBox(height: 10,),
                      const Text("We use the information we collect to respond to your inquiries, process your orders, and provide you with the best possible service.\nWe may also use your information to send you promotional emails or newsletters, but you can opt out of these communications at any time."),
                      const SizedBox(height: 20,),
                      Text('Information Sharing:', style: Styles.policyTitleStyle,),
                      const SizedBox(height: 10,),
                      const Text("We do not sell, trade, or otherwise transfer your personal information to third parties without your consent, except as required by law or to fulfill your request (e.g., sharing your contact information with our painters)."),
                      const SizedBox(height: 20,),
                      Text('Data Security:', style: Styles.policyTitleStyle,),
                      const SizedBox(height: 10,),
                      const Text("We take reasonable measures to protect your personal information from unauthorized access, use, or disclosure. However, no method of transmission over the internet or electronic storage is 100% secure."),
                      const SizedBox(height: 20,),
                      Text('Cookies:', style: Styles.policyTitleStyle,),
                      const SizedBox(height: 10,),
                      const Text("We use cookies to enhance your experience on our website. You can choose to disable cookies in your browser settings, but this may affect your ability to access certain features of our website."),
                      const SizedBox(height: 20,),
                      Text('Changes to This Privacy Policy:', style: Styles.policyTitleStyle,),
                      const SizedBox(height: 10,),
                      const Text("We reserve the right to modify this Privacy Policy at any time. Changes will be effective immediately upon posting on our website."),
                      const SizedBox(height: 20,),
                      Text('Contact Us:', style: Styles.policyTitleStyle,),
                      const SizedBox(height: 10,),
                      const Text("If you have any questions or concerns about our Privacy Policy, please contact us at [Your Contact Information]."),
                      const SizedBox(height: 30,),
                      Text('Thank you for trusting Wepainwell with your personal information. Your privacy is important to us.', style: Styles.policyTitleStyle,),
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
      endDrawer: const Menu(),
    ));
  }
}
