import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/styles.dart';

import 'Components/bottom_navigation.dart';
import 'Components/menu.dart';

class Faq extends StatefulWidget {
  const Faq({super.key});

  @override
  State<Faq> createState() => _FAQState();
}

class _FAQState extends State<Faq> {
  ApiService apiService = ApiService();
  List<dynamic> faqList = [];

  Future<void> initFAQ() async {
    final data = await apiService.getFAQ();
    setState(() {
      faqList = data;
    });
  }

  @override
  void initState() {
    super.initState();
    initFAQ();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text('FAQ'), actions: [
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
            Stack(
              children: [
                Positioned.fill(
                  child: SvgPicture.asset(
                    'assets/images/faq-bg.svg',
                    width: MediaQuery.of(context).size.width,
                    fit: BoxFit.cover, // Ensure it covers the area properly
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 100, 10, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (faqList.isEmpty)
                        const Center(
                          child: SizedBox(
                            height: 50,
                            width: 50,
                            child: CircularProgressIndicator(
                                strokeWidth: 5), // Optional: Adjust thickness
                          ),
                        )
                      else
                        ListView.builder(
                          itemCount: faqList.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text(
                                faqList[index]['question'],
                                style: Styles.policyTitleStyle,
                              ),
                              subtitle: Text(faqList[index]['answer']),
                            );
                          },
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
