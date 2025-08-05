import 'dart:io';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:wpw/Controllers/auth_controller.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/Views/Components/faq_expandable.dart';
import 'package:wpw/Views/Components/package_panel.dart';
import 'package:wpw/Views/Components/step_progress_indicator.dart';
import 'package:wpw/styles.dart';
import 'package:wpw/globals.dart' as globals;

class PersonalInformations extends StatefulWidget {
  const PersonalInformations({super.key});

  @override
  State<PersonalInformations> createState() => _PersonalInformationsState();
}

class _PersonalInformationsState extends State<PersonalInformations> {
  AuthController authController = AuthController();
  PreferenceService preferenceService = PreferenceService();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController address = TextEditingController();
  final informationForm = GlobalKey<FormState>();

  Future<void> getUser() async {
    final packageController =
        Provider.of<PackageController>(context, listen: false);

    Map<String, dynamic> userData = await authController.getUser();
    String addressText =
        await preferenceService.getData('string', 'userLocation') ?? '';

    setState(() {
      name.text = packageController.name.isNotEmpty
          ? packageController.name
          : userData['name'] ?? '';
      phone.text = packageController.phoneNumber.isNotEmpty
          ? packageController.phoneNumber
          : userData['phone'] ?? '';
      email.text = packageController.email.isNotEmpty
          ? packageController.email
          : userData['email'] ?? '';
      address.text = packageController.address.isNotEmpty
          ? packageController.address
          : addressText;
    });
  }

  @override
  void initState() {
    super.initState();
    getUser();

    name.addListener(() => setState(() {}));
    phone.addListener(() => setState(() {}));
    email.addListener(() => setState(() {}));
    address.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);

    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
            centerTitle: true,
            title: Platform.isIOS
                ? const Text('Personal information')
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
            child: SlidingUpPanel(
              minHeight: Platform.isIOS ? 20 : 100,
              maxHeight: Platform.isIOS ? 400 : 600,
              color:
                  Platform.isAndroid ? const Color(0xffD9D9D9) : Colors.white,
              borderRadius: Platform.isAndroid
                  ? const BorderRadius.only(
                      topRight: Radius.circular(15),
                      topLeft: Radius.circular(15))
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
                          value: 0.7,
                          backgroundColor: const Color(0xffE5E5E5),
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(15),
                        ),
                      if (Platform.isAndroid)
                        const StepProgressIndicator(
                          strokeWidth: 2,
                          currentStep: 3,
                        ),
                      const SizedBox(
                        height: 20,
                      ),
                      Form(
                          key: informationForm,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                  height: 24, child: const Text('Your Name')),
                              TextFormField(
                                  style:
                                      name.text.isNotEmpty && Platform.isAndroid
                                          ? const TextStyle(
                                              fontWeight: FontWeight.bold)
                                          : null,
                                  controller: name,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Name is required';
                                    }
                                    if (!RegExp(r'^[a-zA-Z\s]+$')
                                        .hasMatch(value)) {
                                      return 'Name cannot contain numbers or special characters';
                                    }
                                    return null;
                                  },
                                  decoration: Platform.isIOS
                                      ? Styles.inputBasicsIos
                                      : Styles.inputBasicsAndroid.copyWith(
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 10, vertical: 10),
                                          hintText: 'Name',
                                          hintStyle: const TextStyle(
                                              color: Colors.black45),
                                          fillColor: name.text.isNotEmpty
                                              ? Colors.grey[300]
                                              : Colors.white,
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                            borderSide: BorderSide(
                                              color: name.text.isNotEmpty
                                                  ? Colors.black
                                                  : Colors.grey,
                                              width:
                                                  name.text.isNotEmpty ? 4 : 2,
                                            ),
                                          )),
                                  onChanged: (value) {}),
                              const SizedBox(
                                height: 20,
                              ),
                              const Text('Phone Number'),
                              const SizedBox(
                                height: 5,
                              ),
                              TextFormField(
                                  style: phone.text.isNotEmpty &&
                                          Platform.isAndroid
                                      ? const TextStyle(
                                          fontWeight: FontWeight.bold)
                                      : null,
                                  keyboardType: TextInputType.phone,
                                  controller: phone,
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
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 10),
                                          hintText: 'Phone Number',
                                          hintStyle: const TextStyle(
                                              color: Colors.black45),
                                          fillColor: phone.text.isNotEmpty
                                              ? Colors.grey[300]
                                              : Colors.white,
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                            borderSide: BorderSide(
                                              color: phone.text.isNotEmpty
                                                  ? Colors.black
                                                  : Colors.grey,
                                              width:
                                                  phone.text.isNotEmpty ? 4 : 2,
                                            ),
                                          )),
                                  onChanged: (value) {
                                    if (informationForm.currentState != null) {
                                      informationForm.currentState!.validate();
                                    }
                                  }),
                              const SizedBox(
                                height: 20,
                              ),
                              const Text('Email Address'),
                              const SizedBox(
                                height: 5,
                              ),
                              TextFormField(
                                  style: email.text.isNotEmpty &&
                                          Platform.isAndroid
                                      ? const TextStyle(
                                          fontWeight: FontWeight.bold)
                                      : null,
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
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 10),
                                          hintText: 'Email Address',
                                          hintStyle: const TextStyle(
                                              color: Colors.black45),
                                          fillColor: email.text.isNotEmpty
                                              ? Colors.grey[300]
                                              : Colors.white,
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                            borderSide: BorderSide(
                                              color: email.text.isNotEmpty
                                                  ? Colors.black
                                                  : Colors.grey,
                                              width:
                                                  email.text.isNotEmpty ? 4 : 2,
                                            ),
                                          )),
                                  onChanged: (value) {}),
                              const SizedBox(
                                height: 20,
                              ),
                              const Text('Address'),
                              const SizedBox(
                                height: 5,
                              ),
                              TextFormField(
                                  style: address.text.isNotEmpty &&
                                          Platform.isAndroid
                                      ? const TextStyle(
                                          fontWeight: FontWeight.bold)
                                      : null,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Address is required';
                                    }
                                    return null;
                                  },
                                  controller: address,
                                  maxLines: 2,
                                  minLines: 1,
                                  decoration: Platform.isIOS
                                      ? Styles.inputBasicsIos
                                      : Styles.inputBasicsAndroid.copyWith(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 10),
                                          hintText: 'Address',
                                          hintStyle: const TextStyle(
                                              color: Colors.black45),
                                          fillColor: address.text.isNotEmpty
                                              ? Colors.grey[300]
                                              : Colors.white,
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12.0),
                                            borderSide: BorderSide(
                                              color: address.text.isNotEmpty
                                                  ? Colors.black
                                                  : Colors.grey,
                                              width: address.text.isNotEmpty
                                                  ? 4
                                                  : 2,
                                            ),
                                          )),
                                  onChanged: (value) {
                                    if (informationForm.currentState != null) {
                                      informationForm.currentState!.validate();
                                    }
                                  }),
                              const SizedBox(
                                height: 20,
                              ),
                              ElevatedButton(
                                  style: Styles.iOSButtonStyle,
                                  onPressed: () {
                                    if (informationForm.currentState!
                                        .validate()) {
                                      packageController.setName(name.text);
                                      packageController
                                          .setPhoneNumber(phone.text);
                                      packageController.setEmail(email.text);
                                      packageController
                                          .setAddress(address.text);
                                      Navigator.pushNamed(
                                          context, '/orders/summary');
                                    }
                                  },
                                  child: Text(
                                    Platform.isIOS
                                        ? 'Next'
                                        : 'Next'.toUpperCase(),
                                    style: Platform.isAndroid
                                        ? Styles.androidButtonTextStyle
                                        : null,
                                  ))
                            ],
                          ))
                    ],
                  ),
                ),
              ),
            )),
        endDrawer: const FaqExpandable(),
      ),
    );
  }
}
