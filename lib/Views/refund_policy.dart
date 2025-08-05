import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wpw/styles.dart';

import 'Components/bottom_navigation.dart';
import 'Components/menu.dart';

class RefundPolicy extends StatelessWidget {
  const RefundPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Refund Policy',
          ),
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
      bottomNavigationBar: const BottomNavigation(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 30,
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: Text(
                "At We paint well, we want you to be completely satisfied with our services. If you are not satisfied with your paint job, please review our refund policy below:",
                style: TextStyle(
                    fontSize: 12, color: Colors.black, fontFamily: 'Poppins'),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Stack(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height + 180,
                  width: double.infinity,
                  // force minimum height to fit content
                  margin: const EdgeInsets.only(top: 0),
                  child: SvgPicture.asset(
                    'assets/images/refund-bg.svg',
                    fit: BoxFit.fill,
                    alignment: Alignment.topCenter,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 100, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Refund Eligibility:',
                        style: Styles.policyTitleStyle,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                          "Refunds are only offered in cases where the paint job does not meet our quality standards or if there are significant issues with the workmanship.\nTo be eligible for a refund, you must notify us within [number] days of the completion of the paint job and provide supporting evidence of the issue.",
                          style: Styles.policyParagraphStyle),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Refund Process:',
                        style: Styles.policyTitleStyle,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "Once your refund request is received and approved, we will initiate a refund to your original method of payment.\nYou will receive the refund within [number] days, depending on your card issuer's policies.",
                        style: Styles.policyParagraphStyle,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Non-Refundable Items:',
                        style: Styles.policyTitleStyle,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "Certain items are non-refundable, including any deposits or payments made for custom paint colors or special order materials.",
                        style: Styles.policyParagraphStyle,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Cancellation Policy:',
                        style: Styles.policyTitleStyle,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "If you wish to cancel your paint job before work has begun, please notify us as soon as possible. Depending on the stage of the project, a cancellation fee may apply.",
                        style: Styles.policyParagraphStyle,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Contact Us:',
                        style: Styles.policyTitleStyle,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "If you have any questions or concerns about our Privacy Policy, please contact us at [Your Contact Information].",
                        style: Styles.policyParagraphStyle,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Thank you for trusting Wepaintwell with your personal information. Your privacy is important to us.',
                        style: Styles.policyTitleStyle,
                      ),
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
