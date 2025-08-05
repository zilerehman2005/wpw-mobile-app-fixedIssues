import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/styles.dart';

class FaqExpandable extends StatefulWidget {
  const FaqExpandable({super.key});

  @override
  State<FaqExpandable> createState() => _FAQExpandableState();
}

class _FAQExpandableState extends State<FaqExpandable> {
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
            appBar: AppBar(
                automaticallyImplyLeading: false,
                centerTitle: true,
                title: const Text('FAQ'),
                actions: [
                  Builder(
                    builder: (context) => IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(Icons.close),
                    ),
                  )
                ]),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(
                    height: 30,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                    child: Column(
                      children: [
                        const Center(
                          child: Icon(
                            Icons.info_outline,
                            size: 70,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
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
                            itemCount: min(faqList.length, 3),
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              return ListTile(
                                title: Text(
                                  faqList[index]['question'],
                                  style: Styles.policyTitleStyle,
                                  textAlign: TextAlign.center,
                                ),
                                subtitle: Text(faqList[index]['answer']),
                              );
                            },
                          ),
                        const SizedBox(
                          height: 20,
                        ),
                        ElevatedButton(
                            style: Styles.iOSButtonStyle,
                            onPressed: () {
                              Navigator.pushNamed(context, '/faq');
                            },
                            child: Text(
                              Platform.isIOS
                                  ? 'View All'
                                  : 'View All'.toUpperCase(),
                              style: Platform.isAndroid
                                  ? Styles.androidButtonTextStyle
                                  : null,
                            )),
                        const SizedBox(
                          height: 100,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )));
  }
}
