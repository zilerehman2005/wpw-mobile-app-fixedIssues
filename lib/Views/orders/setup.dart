import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/locations_controller.dart';
import 'package:wpw/Controllers/order_controller.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/Views/Components/custom_radio_button.dart';
import 'package:wpw/Views/Components/faq_expandable.dart';
import 'package:wpw/Views/Components/step_progress_indicator.dart';
import 'package:wpw/globals.dart' as globals;
import 'package:wpw/styles.dart';

class Setup extends StatefulWidget {
  const Setup({super.key});

  @override
  State<Setup> createState() => _SetupState();
}

class _SetupState extends State<Setup> {
  OrderController orderController = OrderController();
  PreferenceService preferenceService = PreferenceService();
  TextEditingController apartmentSize = TextEditingController();
  TextEditingController location = TextEditingController();
  dynamic numberOfBedrooms = 0;
  DateTime startDate = DateTime.now().add(const Duration(days: 2));
  String lightColored = 'Yes';
  String emptyProperty = 'Yes';
  int _locationId = 0;
  TextEditingController dateController = TextEditingController();
  final setupForm = GlobalKey<FormState>();
  bool isButtonDisabled = true;
  LocationsController locationsController = LocationsController();
  ApiService apiService = ApiService();
  bool isLoading = false;
  List<Map<String, dynamic>> cityList = [];

  bool isLightColor = true;
  bool isPropertyEmpty = true;
  bool paintCeiling = true;

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: startDate,
        firstDate: DateTime.now().add(const Duration(days: 2)),
        lastDate: DateTime(2101));
    if (picked != null && picked != startDate) {
      setState(() {
        startDate = picked;
        dateController.text = DateFormat('dd/MM/yyyy').format(startDate);
      });
    }
  }

  Future<void> getUserLocation() async {
    String? userLocation =
        await locationsController.getUserPreferenceLocation();
    if (userLocation != null) {
      setState(() {
        location.text = userLocation;
      });
    } else {
      Navigator.pushReplacementNamed(context, '/set-location');
    }
  }

  Future<void> getCityList() async {
    final list = await locationsController.getCityList();
    setState(() {
      cityList = list;
    });
  }

  @override
  void initState() {
    super.initState();
    getUserLocation();
    getCityList();
    apartmentSize.addListener(() => setState(() {}));
    dateController.addListener(() => setState(() {}));
    location.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);
    return SafeArea(
        child: GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        // resizeToAvoidBottomInset: false,
        resizeToAvoidBottomInset: true, // Allow resizing for keyboard
        appBar: AppBar(
            centerTitle: true,
            title: Platform.isIOS
                ? const Text('Estimated Costs')
                : const Text(
                    'Estimated Cost',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
            child: Column(
              children: [
                const SizedBox(
                  height: 20,
                ),
                if (Platform.isIOS)
                  LinearProgressIndicator(
                    value: 0.01,
                    backgroundColor: const Color(0xffE5E5E5),
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(15),
                  ),
                if (Platform.isAndroid)
                  const StepProgressIndicator(
                    strokeWidth: 2,
                  ),
                const SizedBox(
                  height: 40,
                ),
                Form(
                    key: setupForm,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // if (packageController
                        //         .service.properties['internalExternal'] ==
                        //     true)
                        //   Column(
                        //     mainAxisAlignment: MainAxisAlignment.start,
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       const Text('What kind of paint job ?'),
                        //       Row(
                        //         mainAxisAlignment: MainAxisAlignment.start,
                        //         children: [
                        //           CustomRadioButton(
                        //               value: 'internal',
                        //               groupValue: packageController.serviceType,
                        //               onChanged: (value) {
                        //                 packageController.setServiceType(value);
                        //               }),
                        //           GestureDetector(
                        //             onTap: () {
                        //               packageController
                        //                   .setServiceType('internal');
                        //             },
                        //             child: Text(
                        //               'Internal',
                        //               style: packageController.serviceType ==
                        //                           'internal' &&
                        //                       Platform.isAndroid
                        //                   ? const TextStyle(
                        //                       fontWeight: FontWeight.bold)
                        //                   : null,
                        //             ),
                        //           ),
                        //           const SizedBox(
                        //             width: 15,
                        //           ),
                        //           CustomRadioButton(
                        //               value: 'external',
                        //               groupValue: packageController.serviceType,
                        //               onChanged: (value) {
                        //                 packageController.setServiceType(value);
                        //               }),
                        //           GestureDetector(
                        //             onTap: () {
                        //               packageController
                        //                   .setServiceType('external');
                        //             },
                        //             child: Text(
                        //               'External',
                        //               style: packageController.serviceType ==
                        //                           'external' &&
                        //                       Platform.isAndroid
                        //                   ? const TextStyle(
                        //                       fontWeight: FontWeight.bold)
                        //                   : null,
                        //             ),
                        //           )
                        //         ],
                        //       ),
                        //       const SizedBox(
                        //         height: 15,
                        //       )
                        //     ],
                        //   ),
                        const Text('Apartment size'),
                        const SizedBox(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                                child: TextFormField(
                              controller: apartmentSize,
                              inputFormatters: [
                                FilteringTextInputFormatter
                                    .digitsOnly, // Prevent decimals
                              ],
                              style: apartmentSize.text.isNotEmpty &&
                                      Platform.isAndroid
                                  ? const TextStyle(fontWeight: FontWeight.bold)
                                  : null,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Apartment size is required';
                                }
                                if (int.tryParse(value) == null) {
                                  return 'Apartment size must be a number';
                                }
                                return null;
                              },
                              keyboardType: TextInputType.number,
                              decoration: Platform.isIOS
                                  ? Styles.inputBasicsIos
                                  : Styles.inputBasicsAndroid.copyWith(
                                      hintText: 'Size',
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              vertical: 10, horizontal: 10),
                                      hintStyle: const TextStyle(
                                          color: Colors.black45, fontSize: 14),
                                      fillColor: apartmentSize.text.isNotEmpty
                                          ? Colors.grey[300]
                                          : Colors.white,
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                        borderSide: BorderSide(
                                          color: apartmentSize.text.isNotEmpty
                                              ? Colors.black
                                              : Colors.grey,
                                          width: apartmentSize.text.isNotEmpty
                                              ? 4
                                              : 2,
                                        ),
                                      )),
                            )),
                            Flexible(
                                child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CustomRadioButton(
                                  value: 'sqm',
                                  groupValue: packageController.measure,
                                  onChanged: (value) {
                                    packageController.setMeasure('sqm');
                                  },
                                ),
                                GestureDetector(
                                  onTap: () {
                                    packageController.setMeasure('sqm');
                                  },
                                  child: Text(
                                    'm²',
                                    style: packageController.measure == 'sqm' &&
                                            Platform.isAndroid
                                        ? const TextStyle(
                                            fontWeight: FontWeight.bold)
                                        : null,
                                  ),
                                ),
                                const SizedBox(width: 10), // Spacing
                                CustomRadioButton(
                                  value: 'sqft',
                                  groupValue: packageController.measure,
                                  onChanged: (value) {
                                    packageController.setMeasure('sqft');
                                  },
                                ),
                                GestureDetector(
                                  onTap: () {
                                    packageController.setMeasure('sqft');
                                  },
                                  child: Text(
                                    'sq ft',
                                    style:
                                        packageController.measure == 'sqft' &&
                                                Platform.isAndroid
                                            ? const TextStyle(
                                                fontWeight: FontWeight.bold)
                                            : null,
                                  ),
                                ),
                              ],
                            ))
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        packageController.serviceType == 'internal'
                            ? const Text('Number of bedrooms')
                            : const Text('Number of floors'),
                        const SizedBox(
                          height: 5,
                        ),
                        if (Platform.isIOS)
                          DropdownButtonFormField(
                            items: <dynamic>[
                              packageController.serviceType == 'internal'
                                  ? 'Studio'
                                  : 'Ground Level',
                              1,
                              2,
                              3,
                              'More than 4'
                            ].map<DropdownMenuItem<dynamic>>((dynamic value) {
                              return DropdownMenuItem<dynamic>(
                                value: value,
                                child: Text(value.toString()),
                              );
                            }).toList(),
                            onChanged: (dynamic value) {
                              if (value != null) {
                                setState(() {
                                  numberOfBedrooms = value;
                                });
                                packageController.setNumberOfBedrooms(value);
                              }
                            },
                            decoration:
                                Platform.isIOS ? Styles.inputBasicsIos : null,
                          ),
                        if (Platform.isAndroid)
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    numberOfBedrooms =
                                        packageController.serviceType ==
                                                'internal'
                                            ? 'Studio'
                                            : 'Ground Level';
                                  });
                                  packageController.setNumberOfBedrooms(
                                      packageController.serviceType ==
                                              'internal'
                                          ? 'Studio'
                                          : 'Ground Level');
                                },
                                child: Container(
                                  height: 45,
                                  width: packageController.serviceType ==
                                          'internal'
                                      ? 68
                                      : 105,
                                  decoration: BoxDecoration(
                                      color: numberOfBedrooms == 'Studio' ||
                                              numberOfBedrooms == 'Ground Level'
                                          ? const Color(0xffe5e5e5)
                                          : Colors.white,
                                      border: Border.all(
                                          color: Colors.black,
                                          width: numberOfBedrooms == 'Studio' ||
                                                  numberOfBedrooms ==
                                                      'Ground Level'
                                              ? 4
                                              : 2),
                                      borderRadius: BorderRadius.circular(15)),
                                  child: Center(
                                    child: Text(
                                      packageController.serviceType ==
                                              'internal'
                                          ? 'Studio'
                                          : 'Ground Level',
                                      style: TextStyle(
                                          fontWeight:
                                              numberOfBedrooms == 'Studio'
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                          color: Color(0x80000000)),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              SizedBox(
                                width: 45,
                                height: 45,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      numberOfBedrooms = 1;
                                    });
                                    packageController.setNumberOfBedrooms(1);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: numberOfBedrooms == 1
                                            ? const Color(0xffe5e5e5)
                                            : Colors.white,
                                        border: Border.all(
                                            color: Colors.black,
                                            width:
                                                numberOfBedrooms == 1 ? 4 : 2),
                                        borderRadius:
                                            BorderRadius.circular(15)),
                                    child: Center(
                                      child: Text(
                                        '1',
                                        style: TextStyle(
                                            fontWeight: numberOfBedrooms == 1
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            color: Color(0x80000000)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              SizedBox(
                                width: 45,
                                height: 45,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      numberOfBedrooms = 2;
                                    });
                                    packageController.setNumberOfBedrooms(2);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: numberOfBedrooms == 2
                                            ? const Color(0xffe5e5e5)
                                            : Colors.white,
                                        border: Border.all(
                                            color: Colors.black,
                                            width:
                                                numberOfBedrooms == 2 ? 4 : 2),
                                        borderRadius:
                                            BorderRadius.circular(15)),
                                    child: Center(
                                      child: Text(
                                        '2',
                                        style: TextStyle(
                                            fontWeight: numberOfBedrooms == 2
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            color: Color(0x80000000)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              SizedBox(
                                width: 45,
                                height: 45,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      numberOfBedrooms = 3;
                                    });
                                    packageController.setNumberOfBedrooms(3);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: numberOfBedrooms == 3
                                            ? const Color(0xffe5e5e5)
                                            : Colors.white,
                                        border: Border.all(
                                            color: Colors.black,
                                            width:
                                                numberOfBedrooms == 3 ? 4 : 2),
                                        borderRadius:
                                            BorderRadius.circular(15)),
                                    child: Center(
                                      child: Text(
                                        '3',
                                        style: TextStyle(
                                            fontWeight: numberOfBedrooms == 3
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            fontSize: 14,
                                            color: Color(0x80000000)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Flexible(
                                fit: FlexFit.loose,
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      numberOfBedrooms = 'More than 4';
                                    });

                                    packageController
                                        .setNumberOfBedrooms(numberOfBedrooms);
                                  },
                                  child: Container(
                                    height: 45,
                                    padding: EdgeInsets.only(left: 5, right: 5),
                                    decoration: BoxDecoration(
                                        color: numberOfBedrooms == 'More than 4'
                                            ? const Color(0xffe5e5e5)
                                            : Colors.white,
                                        border: Border.all(
                                            color: Colors.black,
                                            width: numberOfBedrooms ==
                                                    'More than 4'
                                                ? 4
                                                : 2),
                                        borderRadius:
                                            BorderRadius.circular(15)),
                                    child: Center(
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          'More than 4',
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: numberOfBedrooms ==
                                                      'More than 4'
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                              color: Color(0x80000000)),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        const SizedBox(
                          height: 20,
                        ),
                        const Text('When do you want a project to start ?'),
                        const SizedBox(
                          height: 5,
                        ),
                        TextFormField(
                          controller: dateController,
                          style: dateController.text.isNotEmpty &&
                                  Platform.isAndroid
                              ? const TextStyle(fontWeight: FontWeight.bold)
                              : null,
                          decoration: Platform.isIOS
                              ? Styles.inputBasicsIos
                              : Styles.inputBasicsAndroid.copyWith(
                                  hintText: 'Calender',
                                  contentPadding: const EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 10),
                                  hintStyle: const TextStyle(
                                      color: Colors.black45, fontSize: 14),
                                  fillColor: dateController.text.isNotEmpty
                                      ? Colors.grey[300]
                                      : Colors.white,
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                    borderSide: BorderSide(
                                      color: dateController.text.isNotEmpty
                                          ? Colors.black
                                          : Colors.grey,
                                      width: dateController.text.isNotEmpty
                                          ? 4
                                          : 2,
                                    ),
                                  )),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Start date is required';
                            }
                            return null;
                          },
                          readOnly: true,
                          onTap: () {
                            selectDate(context);
                          },
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        const Text(
                            'In which city is painting service needed ?'),
                        const SizedBox(
                          height: 5,
                        ),
                        DropdownButtonFormField(
                          hint: const Text(
                            'City',
                            style: TextStyle(
                                color: Colors.black45,
                                fontSize: 14,
                                fontWeight: FontWeight.normal),
                          ),
                          items: cityList
                              .map<DropdownMenuItem<dynamic>>((dynamic data) {
                            return DropdownMenuItem<dynamic>(
                              enabled: data['active'] == 1,
                              value: data['id'],
                              child: Text(
                                  '${data['name']} ${data['active'] == 0 ? '(Coming soon)' : ''}',
                                  style: TextStyle(
                                    color: data['active'] == 0
                                        ? Colors.grey
                                        : Colors.black,
                                  )),
                            );
                          }).toList(),
                          onChanged: (dynamic value) {
                            if (value != null) {
                              packageController.setLocationId(value);
                              setState(() {
                                _locationId = value;
                              });
                            }
                          },
                          style: Platform.isAndroid && _locationId != 0
                              ? const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'SFProHeavy')
                              : null,

                          decoration: Platform.isIOS
                              ? Styles.inputBasicsIos
                              : Styles.inputBasicsAndroid.copyWith(
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 10),
                                  hintText: '',
                                  hintStyle: const TextStyle(
                                    color: Colors.black45,
                                    fontSize: 14,
                                  ),
                                  fillColor: location.text.isNotEmpty
                                      ? Colors.grey[300]
                                      : Colors.white,
                                  alignLabelWithHint: true,
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                    borderSide: BorderSide(
                                      color: location.text.isNotEmpty
                                          ? Colors.black
                                          : Colors.grey,
                                      width: location.text.isNotEmpty ? 4 : 2,
                                    ),
                                  )),
                          // decoration:
                          //     Platform.isIOS ? Styles.inputBasicsIos : null,
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        const Text('Project location'),
                        const SizedBox(
                          height: 5,
                        ),
                        TypeAheadField<String>(
                          suggestionsCallback: (search) =>
                              locationsController.getAddressPredictions(search),
                          builder: (context, controller, focusNode) {
                            return TextFormField(
                              style: location.text.isNotEmpty &&
                                      Platform.isAndroid
                                  ? const TextStyle(fontWeight: FontWeight.bold)
                                  : null,
                              minLines: 1,
                              maxLines: 4,
                              controller: location,
                              focusNode: focusNode,
                              decoration: Platform.isIOS
                                  ? Styles.inputBasicsIos
                                  : Styles.inputBasicsAndroid.copyWith(
                                      contentPadding: EdgeInsets.symmetric(
                                          vertical: 10, horizontal: 10),
                                      hintText: 'Location',
                                      hintStyle: const TextStyle(
                                          color: Colors.black45, fontSize: 14),
                                      fillColor: location.text.isNotEmpty
                                          ? Colors.grey[300]
                                          : Colors.white,
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                        borderSide: BorderSide(
                                          color: location.text.isNotEmpty
                                              ? Colors.black
                                              : Colors.grey,
                                          width:
                                              location.text.isNotEmpty ? 4 : 2,
                                        ),
                                      )),
                              onChanged: (value) {
                                controller.text = value;
                              },
                            );
                          },
                          itemBuilder: (context, city) {
                            return ListTile(
                              title: Text(city),
                            );
                          },
                          onSelected: (city) {
                            location.text = city;
                          },
                          emptyBuilder: (context) => SizedBox(),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildQuestionBox(
                              question:
                                  "Are your walls already in light color?",
                              imagePlaceholder: 'assets/images/cost_1.svg',
                              isChecked: isLightColor,
                              onTap: () {
                                setState(() {
                                  isLightColor = !isLightColor;
                                });
                                packageController
                                    .setWallRemainLight(isLightColor);
                              },
                            ),
                            if (packageController.serviceType == 'internal')
                              _buildQuestionBox(
                                question: "Is the property currently \nempty?",
                                imagePlaceholder: 'assets/images/cost_2.svg',
                                isChecked: isPropertyEmpty,
                                onTap: () {
                                  setState(() {
                                    isPropertyEmpty = !isPropertyEmpty;
                                  });
                                  packageController
                                      .setPropertyEmpty(isPropertyEmpty);
                                },
                              ),
                            _buildQuestionBox(
                              question:
                                  "Do we want to have the ceiling painted as well?",
                              imagePlaceholder: 'assets/images/cost_3.svg',
                              isChecked: paintCeiling,
                              onTap: () {
                                setState(() {
                                  paintCeiling = !paintCeiling;
                                });
                                packageController.setPainCeling(paintCeiling);
                              },
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            if (setupForm.currentState!.validate()) {
                              if (packageController.locationId == 0) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      backgroundColor: Colors.redAccent,
                                      content: const Text(
                                        'Please choose the city where the painting service needed',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(color: Colors.black),
                                      )),
                                );
                                return;
                              }

                              setState(() {
                                isLoading = true;
                              });

                              final dubai = await locationsController
                                  .checkIfAddresIsInDubai(location.text);
                              if (dubai['success'] == false) {
                                setState(() {
                                  isLoading = false;
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      backgroundColor: Colors.yellow,
                                      content: const Text(
                                        'We are currently only serving in Dubai area',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(color: Colors.black),
                                      )),
                                );
                                return;
                              }

                              packageController
                                  .setLocationAreas(dubai['areas']);
                              packageController
                                  .setLocationAreas(dubai['areas']);
                              packageController
                                  .setProjectLocation(location.text);
                              packageController
                                  .setStartDate(dateController.text);
                              packageController.setColorToPick(1);
                              packageController.resetColor();
                              final response =
                                  await packageController.setInitialEstimate();
                              setState(() {
                                isLoading = false;
                              });
                              if (response['success'] == true) {
                                Navigator.pushNamed(
                                    context, '/orders/choose-package');
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      backgroundColor: Colors.red,
                                      content: Text(
                                        response['message'],
                                        textAlign: TextAlign.center,
                                      )),
                                );
                              }
                            }
                          },
                          style: Styles.iOSButtonStyle,
                          child: !isLoading
                              ? Text(
                                  Platform.isIOS
                                      ? 'Generate Prices'
                                      : 'Generate Prices'.toUpperCase(),
                                  style: Platform.isAndroid
                                      ? Styles.androidButtonTextStyle
                                      : null,
                                )
                              : const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(),
                                ),
                        ),
                        const SizedBox(
                          height: 20,
                        )
                      ],
                    ))
              ],
            ),
          ),
        ),
        endDrawer: const FaqExpandable(),
      ),
    ));
  }

  Widget _buildQuestionBox({
    required String question,
    required String imagePlaceholder,
    required bool isChecked,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Text(
              question,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 12),
            SvgPicture.asset(
              imagePlaceholder,
            ),
            SizedBox(height: 12),
            Container(
              width: 46,
              height: 46,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: Colors.black, width: 2)),
              child: isChecked
                  ? SvgPicture.asset(
                      'assets/images/check-green.svg',
                    )
                  : null,
            )
          ],
        ),
      ),
    );
  }
}
