import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Views/Components/faq_expandable.dart';
import 'package:wpw/Views/Components/package_panel.dart';
import 'package:wpw/Views/Components/step_progress_indicator.dart';
import 'package:wpw/styles.dart';
import 'package:wpw/globals.dart' as globals;

class Summary extends StatefulWidget {
  const Summary({super.key});

  @override
  State<Summary> createState() => _SummaryState();
}

class _SummaryState extends State<Summary> {
  Styles styles = Styles();

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
              centerTitle: true,
              title: Platform.isIOS
                  ? const Text('Service Summary')
                  : const Text(
                      'Service Summary',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
              actions: [
                Builder(
                  builder: (context) => IconButton(
                    onPressed: () {
                      Scaffold.of(context).openEndDrawer();
                    },
                    icon: const Icon(Icons.info_outline),
                  ),
                )
              ]),
          body: SlidingUpPanel(
            minHeight: Platform.isIOS ? 20 : 100,
            maxHeight: 600,
            color: Platform.isAndroid ? const Color(0xffD9D9D9) : Colors.white,
            borderRadius: Platform.isAndroid
                ? const BorderRadius.only(
                    topRight: Radius.circular(15), topLeft: Radius.circular(15))
                : null,
            panel: const PackagePanel(),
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
                      LinearProgressIndicator(
                        value: 1,
                        backgroundColor: const Color(0xffE5E5E5),
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15),
                      ),
                    if (Platform.isAndroid)
                      const StepProgressIndicator(
                        strokeWidth: 2,
                        currentStep: 4,
                      ),
                    const SizedBox(
                      height: 30,
                    ),
                    Row(
                      children: [
                        Container(
                          height: 250,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: styles.hexToColor(packageController
                                  .service.properties['bgColor'])),
                          child: Padding(
                            padding: const EdgeInsets.all(25),
                            child: Lottie.asset(
                                'assets/images/${packageController.service.id}.json',
                                width: 125),
                          ),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                            child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Service type'),
                            Text(
                              packageController.service.name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const Divider(
                              color: Color(0xffE5E5E5),
                              thickness: 1,
                            ),
                            const Text('Apartement size'),
                            Text(
                              '${packageController.apartmentSize.toStringAsFixed(0)} ${packageController.measure == 'sqm' ? 'm²' : 'sq ft'}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const Divider(
                              color: Color(0xffE5E5E5),
                              thickness: 1,
                            ),
                            packageController.serviceType == 'internal'
                                ? const Text('Number of bedrooms')
                                : const Text('Number of floors'),
                            Text(
                              packageController.numberOfBedrooms.toString(),
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const Divider(
                              color: Color(0xffE5E5E5),
                              thickness: 1,
                            ),
                            const Text('Project start'),
                            Text(
                              packageController.startDate,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            )
                          ],
                        ))
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text('Your Name'),
                        Text(
                          packageController.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const Divider(
                          color: Color(0xffE5E5E5),
                          thickness: 1,
                        ),
                        const Text('Phone Number'),
                        Text(
                          packageController.phoneNumber,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const Divider(
                          color: Color(0xffE5E5E5),
                          thickness: 1,
                        ),
                        const Text('Email Address'),
                        Text(
                          packageController.email,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const Divider(
                          color: Color(0xffE5E5E5),
                          thickness: 1,
                        ),
                        const Text('Address'),
                        Text(
                          packageController.address,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const Divider(
                          color: Color(0xffE5E5E5),
                          thickness: 1,
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        ElevatedButton(
                            style: Styles.iOSButtonStyle,
                            onPressed: () {
                              Navigator.pushNamed(
                                  context, '/orders/price-breakdown');
                            },
                            child: Text(
                              Platform.isIOS
                                  ? 'Go to Price Breakdown'
                                  : 'Go to Price Breakdown'.toUpperCase(),
                              style: Platform.isAndroid
                                  ? Styles.androidButtonTextStyle
                                  : null,
                            )),
                        const SizedBox(
                          height: 200,
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          endDrawer: const FaqExpandable()),
    );
  }
}
