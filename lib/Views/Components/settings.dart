import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:wpw/Controllers/auth_controller.dart';
import 'package:wpw/styles.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool whatsAppSwitch = false;
  bool emailSwitch = false;
  bool isLoading = false;
  AuthController authController = AuthController();

  Future<void> getUserData() async {
    final res = await authController.getUser();
    if (res != null) {
      setState(() {
        whatsAppSwitch = res['notification']['whatsapp'];
        emailSwitch = res['notification']['email'];
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: Platform.isIOS ? 30 : 75,
        ),
        const Text(
            'How do you want to receive transactional notifications, as emails or via WhatsApp, or both. At least one option needs to be selected. '),
        const SizedBox(
          height: 20,
        ),
        Row(
          children: [
            if (Platform.isIOS)
              FlutterSwitch(
                  activeColor: Colors.green,
                  value: emailSwitch,
                  onToggle: (value) {
                    setState(() {
                      emailSwitch = value;
                    });
                  }),
            if (Platform.isAndroid)
              GestureDetector(
                onTap: () {
                  setState(() {
                    emailSwitch = !emailSwitch;
                  });
                },
                child: Container(
                  width: 46,
                  height: 46,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.black, width: 2)),
                  child: emailSwitch
                      ? SvgPicture.asset(
                          'assets/images/check-green.svg',
                        )
                      : null,
                ),
              ),
            const SizedBox(
              width: 15,
            ),
            const Text(
              'Email',
              style: TextStyle(fontSize: 24),
            )
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        Row(
          children: [
            if (Platform.isIOS)
              FlutterSwitch(
                  activeColor: Colors.green,
                  value: whatsAppSwitch,
                  onToggle: (value) {
                    setState(() {
                      whatsAppSwitch = value;
                    });
                  }),
            if (Platform.isAndroid)
              GestureDetector(
                onTap: () {
                  setState(() {
                    whatsAppSwitch = !whatsAppSwitch;
                  });
                },
                child: Container(
                  width: 46,
                  height: 46,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: Colors.black, width: 2)),
                  child: whatsAppSwitch
                      ? SvgPicture.asset(
                          'assets/images/check-green.svg',
                        )
                      : null,
                ),
              ),
            const SizedBox(
              width: 15,
            ),
            const Text(
              'WhatsApp',
              style: TextStyle(fontSize: 24),
            )
          ],
        ),
        const SizedBox(
          height: 40,
        ),
        ElevatedButton(
            style: Styles.iOSButtonStyle,
            onPressed: !isLoading
                ? () async {
                    setState(() {
                      isLoading = true;
                    });
                    final updateRes = await authController.updateUserSettings(
                        {'whatsapp': whatsAppSwitch, 'email': emailSwitch});
                    setState(() {
                      isLoading = false;
                    });
                    if (updateRes['success'] == true) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            backgroundColor: Colors.green,
                            content: Text(
                              'Settings saved successfully',
                              textAlign: TextAlign.center,
                            )),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            backgroundColor: Colors.red,
                            content: Text(
                              'Something went wrong, please try again later',
                              textAlign: TextAlign.center,
                            )),
                      );
                    }
                  }
                : null,
            child: !isLoading
                ? Text(
                    Platform.isAndroid ? 'SAVE' : 'Save',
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
    );
  }
}
