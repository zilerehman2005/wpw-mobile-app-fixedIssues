import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wpw/Controllers/contact_controller.dart';
import 'package:wpw/styles.dart';

import 'Components/bottom_navigation.dart';
import 'Components/menu.dart';

class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
  TextEditingController message = TextEditingController();
  ContactController contactController = ContactController();
  bool loading = false;
  int sended = 0;
  final contactForm = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    message.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      resizeToAvoidBottomInset: false,
      appBar:
          AppBar(centerTitle: true, title: const Text('Contact Us'), actions: [
        Builder(
          builder: (context) => IconButton(
            onPressed: () {
              if (sended == 0) {
                Scaffold.of(context).openEndDrawer();
              } else {
                setState(() {
                  sended = 0;
                });
              }
            },
            icon:
                sended == 0 ? const Icon(Icons.menu) : const Icon(Icons.close),
          ),
        )
      ]),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        child: sended == 0
            ? Form(
                key: contactForm,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (Platform.isIOS) const Text('Your message'),
                    TextFormField(
                        style: message.text.isNotEmpty && Platform.isAndroid
                            ? const TextStyle(fontWeight: FontWeight.bold)
                            : null,
                        minLines: Platform.isIOS ? 2 : 4,
                        maxLines: 4,
                        controller: message,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Message is required';
                          }
                          return null;
                        },
                        decoration: Platform.isIOS
                            ? Styles.inputBasicsIos
                            : Styles.inputBasicsAndroid.copyWith(
                                hintText: 'Your message',
                                hintStyle:
                                    const TextStyle(color: Colors.black45),
                                fillColor: message.text.isNotEmpty
                                    ? Colors.grey[300]
                                    : Colors.white,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                  borderSide: BorderSide(
                                    color: message.text.isNotEmpty
                                        ? Colors.black
                                        : Colors.grey,
                                    width: message.text.isNotEmpty ? 4 : 2,
                                  ),
                                )),
                        onChanged: (value) {}),
                    const SizedBox(
                      height: 25,
                    ),
                    ElevatedButton(
                      onPressed: (loading | message.text.isEmpty)
                          ? null
                          : () async {
                              if (contactForm.currentState!.validate()) {
                                FocusManager.instance.primaryFocus?.unfocus();
                                setState(() {
                                  loading = true;
                                });
                                final response = await contactController
                                    .sendContact(message.text);
                                setState(() {
                                  loading = false;
                                });
                                print('response....${response}');
                                if (response) {

                                  message.text = '';
                                  setState(() {
                                    sended = 1;
                                  });
                                }
                              }
                            },
                      style: Styles.iOSButtonStyle,
                      child: loading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(),
                            )
                          : Text(
                              Platform.isIOS ? 'Send' : 'SEND',
                              style: Platform.isAndroid
                                  ? const TextStyle(fontFamily: 'ArialBold')
                                  : null,
                            ),
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    const Text(
                      'Connect With Us',
                      style: TextStyle(fontFamily: 'SFProHeavy', fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Platform.isIOS
                        ? const Text(
                            'Follow us on social media for the latest updates, tips, and more!',
                            textAlign: TextAlign.center,
                          )
                        : const Padding(
                            padding: EdgeInsets.fromLTRB(30, 0, 30, 0),
                            child: Text(
                              'Follow us on social media for the latest updates, tips, and more!',
                              textAlign: TextAlign.center,
                            ),
                          ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (Platform.isIOS)
                          SvgPicture.asset(
                            'assets/images/facebook.svg',
                            width: 60,
                            height: 60,
                          ),
                        if (Platform.isAndroid)
                          SvgPicture.asset(
                            'assets/images/facebook.svg',
                            width: 60,
                            height: 60,
                          ),
                        const SizedBox(
                          width: 10,
                        ),
                        if (Platform.isIOS)
                          SvgPicture.asset(
                            'assets/images/instagram.svg',
                            width: 60,
                            height: 60,
                          ),
                        if (Platform.isAndroid)
                          SvgPicture.asset(
                            'assets/images/instagram.svg',
                            width: 60,
                            height: 60,
                          ),
                        const SizedBox(
                          width: 10,
                        ),
                        if (Platform.isIOS)
                          SvgPicture.asset(
                            'assets/images/tik-tok.svg',
                            width: 50,
                            height: 50,
                          ),
                        if (Platform.isAndroid)
                          SvgPicture.asset(
                            'assets/images/tik-tok.svg',
                            width: 48,
                            height: 48,
                          ),
                      ],
                    )
                  ],
                ))
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Thank You For Your Message!',
                    style: TextStyle(fontFamily: 'SFProHeavy', fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const Text(
                      'Someone from our team wil reach out to you as soon as possible! '),
                  const SizedBox(
                    height: 20,
                  ),
                  SvgPicture.asset(
                    'assets/images/thank-you-contact.svg',
                  )
                ],
              ),
      ),
      endDrawer: const Menu(),
      bottomNavigationBar: const BottomNavigation(),
    ));
  }
}
