import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:wpw/Controllers/auth_controller.dart';
import 'package:wpw/Controllers/locations_controller.dart';
import 'package:wpw/styles.dart';

class ManualLocation extends StatefulWidget {
  const ManualLocation({super.key});

  @override
  State<ManualLocation> createState() => _ManualLocationState();
}

class _ManualLocationState extends State<ManualLocation> {
  bool allowed = true;
  String? selectedLocation;
  TextEditingController addressTextController = TextEditingController();
  LocationsController locationsController = LocationsController();
  AuthController authController = AuthController();
  bool isInputNotEmpty = false;

  // @override
  // void initState() {
  //   super.initState();
  //   addressTextController.addListener(() {
  //     print('setingStates,.,../././/.');
  //     setState(() {
  //       isInputNotEmpty = addressTextController.text.trim().isNotEmpty;
  //     });
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: Platform.isIOS
          ? AppBar(
              title: const Text('Set Up Your Location'),
              leading: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back_ios)),
            )
          : null,
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: 15,
                  end: 15,
                  bottom: 400,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (Platform.isAndroid)
                      const Padding(
                        padding: EdgeInsets.only(bottom: 30),
                        child: Center(
                          child: Text(
                            'Set Up Your Location',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 18, // Adjust as needed
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    if (Platform.isIOS) const Text('Your location'),
                    const SizedBox(
                      height: 5,
                    ),
                    TypeAheadField<String>(
                      suggestionsCallback: (search) =>
                          locationsController.getAddressPredictions(search),
                      builder: (context, controller, focusNode) {
                        return TextField(
                          controller: addressTextController,
                          focusNode: focusNode,
                          autofocus: true,
                          decoration: (Platform.isIOS
                                  ? Styles.inputBasicsIos
                                  : Styles.inputBasicsAndroid.copyWith(
                                      hintStyle: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.black45,
                                      ),
                                      contentPadding: EdgeInsets.symmetric(
                                          vertical: 10, horizontal: 10)))
                              .copyWith(
                                  hintText:
                                      'Your location'), // Add your hint text here
                          onChanged: (value) {
                            print('Input changed: ${value.trim().isNotEmpty}');
                            setState(() {
                              isInputNotEmpty = value.trim().isNotEmpty;
                            });
                            controller.text =
                                value; // Sync with internal TypeAheadField controller
                          },
                        );
                      },
                      itemBuilder: (context, city) {
                        return ListTile(
                          title: Text(city),
                        );
                      },
                      onSelected: (city) {
                        addressTextController.text = city;
                      },
                      emptyBuilder: (context) =>
                          const SizedBox.shrink(), // cleaner than empty Text
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    ElevatedButton(
                      onPressed: isInputNotEmpty
                          ? () async {
                              FocusManager.instance.primaryFocus?.unfocus();
                              final isDubai = await locationsController
                                  .checkIfAddresIsInDubai(
                                      addressTextController.text);
                              if (isDubai['success'] == false) {
                                setState(() {
                                  allowed = false;
                                });
                              } else {
                                setState(() {
                                  allowed = true;
                                });
                                await locationsController.setUserLocation(
                                    addressTextController.text);
                                bool connected = await authController
                                    .checkIfUserIsConnected();
                                if (!connected) {
                                  Navigator.of(context).pushNamed('/register');
                                } else {
                                  Navigator.of(context).pushNamedAndRemoveUntil(
                                      '/home', (route) => false);
                                }
                              }
                            }
                          : null, // disables button if input is empty
                      style: Styles.iOSButtonStyle.copyWith(
                        backgroundColor: WidgetStateProperty.all<Color>(
                          addressTextController.text.trim().isNotEmpty
                              ? Colors.black
                              : Colors.black26,
                        ),
                      ),
                      child: Text(
                        Platform.isIOS ? 'Confirm' : 'CONFIRM',
                        style: Platform.isAndroid
                            ? const TextStyle(
                                fontFamily: 'ArialBold', color: Colors.white)
                            : null,
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
          Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                width: double.infinity,
                height:
                    MediaQuery.of(context).size.width * 0.898, // 89.8% of width
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: Svg('assets/images/bg-bottom-yellow.svg'),
                    fit: BoxFit.fitWidth,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Image(image: Svg('assets/images/pin-big.svg')),
                    const SizedBox(
                      height: 30,
                    ),
                    if (!allowed)
                      const Text('We are currently only serving in Dubai area')
                  ],
                ),
              ))
        ],
      ),
    ));
  }
}
