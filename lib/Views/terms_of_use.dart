import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wpw/styles.dart';

import 'Components/bottom_navigation.dart';
import 'Components/menu.dart';

class TermsOfUse extends StatelessWidget {
  const TermsOfUse({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Terms of use',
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
                "Welcome to We paint well! By accessing our website and using our services, you agree to comply with and be bound by the following terms and conditions of use. Please read these terms carefully before using our website.",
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
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height + 700,
                  // force minimum height to fit content
                  margin: const EdgeInsets.only(top: 0),
                  child: SvgPicture.asset(
                    'assets/images/tu-bg.svg',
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
                        'Use of Our Website:',
                        style: Styles.policyTitleStyle,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                          "The content of the pages of this website is for your general information and use only. It is subject to change without notice.\nNeither we nor any third parties provide any warranty or guarantee as to the accuracy, timeliness, performance, completeness, or suitability of the information and materials found or offered on this website for any particular purpose.",
                          style: Styles.policyParagraphStyle),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Intellectual Property:',
                        style: Styles.policyTitleStyle,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "This website contains material which is owned by or licensed to us. This material includes, but is not limited to, the design, layout, look, appearance, and graphics. Reproduction is prohibited without our prior written consent.",
                        style: Styles.policyParagraphStyle,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Limitation of Liability:',
                        style: Styles.policyTitleStyle,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "Your use of any information or materials on this website is entirely at your own risk, for which we shall not be liable. It shall be your own responsibility to ensure that any products, services, or information available through this website meet your specific requirements.",
                        style: Styles.policyParagraphStyle,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Links to Other Websites:',
                        style: Styles.policyTitleStyle,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "Our website may contain links to other websites of interest. However, once you have used these links to leave our site, you should note that we do not have any control over that other website. Therefore, we cannot be responsible for the protection and privacy of any information which you provide while visiting such sites.",
                        style: Styles.policyParagraphStyle,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Changes to Terms:',
                        style: Styles.policyTitleStyle,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "We reserve the right to update or modify these terms of use at any time without prior notice. Your use of this website following any such change constitutes your agreement to follow and be bound by the terms as changed.",
                        style: Styles.policyParagraphStyle,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        'Governing Law:',
                        style: Styles.policyTitleStyle,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        "Your use of this website and any dispute arising out of such use of the website is subject to the laws of [Your Country].",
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
