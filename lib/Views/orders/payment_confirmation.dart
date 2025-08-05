import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:wpw/Views/Components/bottom_navigation.dart';
import 'package:wpw/Views/Components/menu.dart';
import 'package:wpw/Views/Components/sharing_block.dart';
import 'package:wpw/globals.dart' as globals;

class PaymentConfirmation extends StatefulWidget {
  const PaymentConfirmation({super.key});

  @override
  State<PaymentConfirmation> createState() => _PaymentConfirmationState();
}

class _PaymentConfirmationState extends State<PaymentConfirmation> {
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
            title: const Text('Payment Confirmation'),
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
        body: GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Padding(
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
                      'Your booking is confirmed!',
                      style: TextStyle(fontSize: 24, fontFamily: 'SFProHeavy'),
                      textAlign: TextAlign.center,
                    ),
                  if (Platform.isAndroid)
                    Text(
                      'Your booking is confirmed!'.toUpperCase(),
                      style:  TextStyle(fontSize: 24, fontFamily: Platform.isIOS ? 'SFPro' : 'Poppins',),
                      textAlign: TextAlign.center,
                    ),
                  const SizedBox(
                    height: 30,
                  ),
                  const Text(
                    'ORDER NUMBER:',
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
                    "Thanks for choosing us! We can’t wait to get started. Your project is in expert hands, and we’re here to deliver a great result you’ll love.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  const Text(
                    'How it works:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment:   CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                'assets/images/number-one.svg',
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width*0.7,
                                padding: EdgeInsets.only(left: 10,top: 10),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Kick-off call & walkthrough',
                                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                        'One of our painters will connect with\nyou to finalize the details, including \npaint color and any special requests.',textAlign: TextAlign.left,),
                                  ],
                                ),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment:   CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                'assets/images/number-two.svg',
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width*0.7,
                                padding: const EdgeInsets.only(left: 10,top: 10),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Prep & protection',
                                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                        'We\'ll take care to cover floors \nand fixed furniture, and tape off outlets or switches to keep them clean.',textAlign: TextAlign.left,),
                                  ],
                                ),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment:   CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                'assets/images/number-three.svg',
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width*0.7,
                                padding: const EdgeInsets.only(left: 10,top: 10),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Surface repair',
                                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                        'We’ll scrape off any flaking paint, patch up cracks, and prep the surface for a fresh coat.'),
                                  ],
                                ),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment:   CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                'assets/images/number-four.svg',
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width*0.7,
                                padding: const EdgeInsets.only(left: 10,top:10),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Final smoothing',
                                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                        'A quick buff and polish to make sure everything’s even, clean, and ready for a flawless finish'),
                                  ],
                                ),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                          const Divider(
                            thickness: 2,
                            color: Colors.black,
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                          SvgPicture.asset(
                            'assets/images/covered.svg',
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          const Text(
                            'What’s covered',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            'Paint, materials, and labour are all included\nAny size bedroom\nFurniture covering & masking\nFull clean-up after we’re done',
                            style: TextStyle(
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                          SvgPicture.asset(
                            'assets/images/mini-van.svg',
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          const Text(
                            'What we bring along',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            'Covers & protective tape\nBrushes, blades & filler tools\nPaint trays and rollers\nA ladder for high spots',
                            style: TextStyle(
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                          SvgPicture.asset(
                            'assets/images/info-violet.svg',
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          const Text(
                            'Heads up',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            'We don’t handle water-damaged areas\nCeiling and balcony work isn’t included in studio paint jobs\nKindly remove any fragile or valuable items in advance',
                            style: TextStyle(
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(
                            height: 25,
                          ),
                        ],
                      )),
                  Container(
                      decoration: BoxDecoration(
                        color: const Color(0xff55CACC),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 30,
                          ),
                          Lottie.asset(
                            'assets/images/thank_you.json',
                            width: 500,
                          ),
                          const SizedBox(
                            height: 10,
                          )
                        ],
                      )),
                  const SizedBox(
                    height: 40,
                  )
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: const BottomNavigation(),
        endDrawer: const Menu(),
      ),
    );
  }
}
