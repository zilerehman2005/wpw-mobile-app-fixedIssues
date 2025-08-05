import 'dart:io';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wpw/Controllers/auth_controller.dart';
import 'package:wpw/Controllers/order_controller.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/Services/user_service.dart';
import 'package:wpw/Views/Components/faq_expandable.dart';
import 'package:wpw/Views/Components/step_progress_indicator.dart';
import 'package:wpw/styles.dart';
import 'package:wpw/globals.dart' as globals;

class UserInformation extends StatefulWidget {
  const UserInformation({super.key});

  @override
  State<UserInformation> createState() => _UserInformationState();
}

class _UserInformationState extends State<UserInformation> {
  AuthController authController = AuthController();
  OrderController orderController = OrderController();
  PreferenceService preferenceService = PreferenceService();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController address = TextEditingController();
  final informationForm = GlobalKey<FormState>();
  bool isLoading = false;

  Future<void> getUser() async {
    Map<String, dynamic> userData = await authController.getUser();
    String addressText =
        await preferenceService.getData('string', 'userLocation');
    setState(() {
      name.text = userData['name'] ?? '';
      phone.text = userData['phone'] ?? '';
      email.text = userData['email'];
      address.text = addressText;
    });
  }

  @override
  void initState() {
    super.initState();
    getUser();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
            centerTitle: true,
            title: Platform.isIOS
                ? const Text('Personal Information')
                : const Text(
                    'Personal information',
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
                      LinearProgressIndicator(
                        value: 0.7,
                        backgroundColor: const Color(0xffE5E5E5),
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15),
                      ),
                    if (Platform.isAndroid)
                      const StepProgressIndicator(
                        strokeWidth: 2,
                        currentStep: 2,
                        totalSteps: 2,
                      ),
                    const SizedBox(
                      height: 20,
                    ),
                    Form(
                        key: informationForm,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Your Name'),
                            const SizedBox(
                              height: 5,
                            ),
                            TextFormField(
                                controller: name,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Name is required';
                                  }
                                  return null;
                                },
                                decoration: Platform.isIOS
                                    ? Styles.inputBasicsIos
                                    : Styles.inputBasicsAndroid.copyWith(
                                        hintText: 'Name',
                                        hintStyle: const TextStyle(
                                            color: Colors.black45)),
                                onChanged: (value) {}),
                            const SizedBox(
                              height: 20,
                            ),
                            const Text('Phone Number'),
                            const SizedBox(
                              height: 5,
                            ),
                            TextFormField(
                                keyboardType: TextInputType.phone,
                                controller: phone,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'[\d+]')), // Only + and digits
                                ],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Phone Number is required';
                                  }

                                  // Normalize
                                  final cleaned = value.replaceAll(' ', '');

                                  // Must start with +971 and be followed by 8 or 9 digits
                                  if (!RegExp(r'^\+971[0-9]{8,9}$')
                                      .hasMatch(cleaned)) {
                                    return 'Enter a valid UAE number like +97150XXXXXXX';
                                  }

                                  // Mobile number check (optional)
                                  if (!RegExp(r'^\+9715[0-9]{8}$')
                                      .hasMatch(cleaned)) {
                                    return 'Only UAE mobile numbers starting with +9715 are allowed';
                                  }

                                  return null;
                                },
                                decoration: Platform.isIOS
                                    ? Styles.inputBasicsIos
                                    : Styles.inputBasicsAndroid.copyWith(
                                        hintText: 'Phone Number',
                                        hintStyle: const TextStyle(
                                            color: Colors.black45)),
                                onChanged: (value) {}),
                            const SizedBox(
                              height: 20,
                            ),
                            const Text('Email Address'),
                            const SizedBox(
                              height: 5,
                            ),
                            TextFormField(
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Email is required';
                                  }
                                  if (!EmailValidator.validate(value!)) {
                                    return 'Incorrect email address';
                                  }
                                  return null;
                                },
                                controller: email,
                                decoration: Platform.isIOS
                                    ? Styles.inputBasicsIos
                                    : Styles.inputBasicsAndroid.copyWith(
                                        hintText: 'Email Address',
                                        hintStyle: const TextStyle(
                                            color: Colors.black45)),
                                onChanged: (value) {}),
                            const SizedBox(
                              height: 20,
                            ),
                            const Text('Address'),
                            const SizedBox(
                              height: 5,
                            ),
                            TextFormField(
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Address is required';
                                  }
                                  return null;
                                },
                                controller: address,
                                maxLines: 2,
                                minLines: 2,
                                decoration: Platform.isIOS
                                    ? Styles.inputBasicsIos
                                    : Styles.inputBasicsAndroid.copyWith(
                                        hintText: 'Address',
                                        hintStyle: const TextStyle(
                                            color: Colors.black45)),
                                onChanged: (value) {}),
                            const SizedBox(
                              height: 20,
                            ),
                            const Divider(),
                            const SizedBox(
                              height: 20,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xffE5E5E5),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Padding(
                                padding: EdgeInsets.all(15),
                                child: Text(
                                    'After submitting the project and personal information, member from our team will contact you as soon as possible.'),
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            ElevatedButton(
                                style: Styles.iOSButtonStyle,
                                onPressed: !isLoading
                                    ? () async {
                                        if (informationForm.currentState!
                                            .validate()) {
                                          globals.name = name.text;
                                          globals.phone = phone.text;
                                          globals.email = email.text;
                                          globals.address = address.text;
                                          setState(() {
                                            isLoading = true;
                                          });
                                          bool createOrder =
                                              await orderController
                                                  .createEstimateOnlyOrder();
                                          setState(() {
                                            isLoading = false;
                                          });
                                          if (createOrder) {
                                            Navigator.pushReplacementNamed(
                                                context,
                                                '/orders/no-checkout/thank-you');
                                          } else {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              const SnackBar(
                                                  backgroundColor: Colors.red,
                                                  content: Text(
                                                    'Something went wrong, please try again later',
                                                    textAlign: TextAlign.center,
                                                  )),
                                            );
                                          }
                                        }
                                      }
                                    : null,
                                child: !isLoading
                                    ? Text(
                                        Platform.isIOS
                                            ? 'Submit'
                                            : 'Submit'.toUpperCase(),
                                        style: Platform.isAndroid
                                            ? Styles.androidButtonTextStyle
                                            : null,
                                      )
                                    : const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(),
                                      ))
                          ],
                        ))
                  ],
                ),
              ),
            )),
        endDrawer: const FaqExpandable(),
      ),
    );
  }
}
