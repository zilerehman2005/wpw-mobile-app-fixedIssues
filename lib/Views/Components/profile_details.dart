import 'dart:io';

import 'package:flutter/material.dart';
import 'package:wpw/Controllers/auth_controller.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/styles.dart';

class ProfileDetails extends StatefulWidget {
  const ProfileDetails({super.key});

  @override
  State<ProfileDetails> createState() => _ProfileDetailsState();
}

class _ProfileDetailsState extends State<ProfileDetails> {
  AuthController authController = AuthController();
  PreferenceService preferenceService = PreferenceService();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController passwordConfirm = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  int userId = 0;
  bool social = true;
  bool passwordHidden = true;

  Future<void> getUserData() async {
    final res = await authController.getUser();
    if (res == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              'You are disconnected, please login',
              textAlign: TextAlign.center,
            )),
      );

      Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
    } else {
      final isSocial = await preferenceService.getData('int', 'social');
      userId = res['id'];
      name.text = res['name'] ?? '';
      phone.text = res['phone'] ?? '';
      email.text = res['email'];

      if (isSocial != null) {
        if (mounted) {
          setState(() {
            social = isSocial == 0 ? false : true;
          });
        }
      }
    }
  }

  showDeleteAccountDialog(BuildContext context) {
    AlertDialog removeAccount = AlertDialog(
      title: const Text('Delete my account'),
      content: const Text('Do you really want to delete your account ?'),
      actions: [
        TextButton(
            onPressed: () {
              authController.deleteUser(context);
            },
            child: const Text(
              'Delete my account',
              style: TextStyle(color: Colors.red),
            )),
        TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancel')),
      ],
    );

    showDialog(
        context: context,
        builder: (context) {
          return removeAccount;
        });
  }

  @override
  void initState() {
    super.initState();
    getUserData();
    name.addListener(() => setState(() {}));
    phone.addListener(() => setState(() {}));
    email.addListener(() => setState(() {}));
    password.addListener(() => setState(() {}));
    passwordConfirm.addListener(() => setState(() {}));
    newPassword.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Your Name'),
          const SizedBox(
            height: 5,
          ),
          TextFormField(
              style: name.text.isNotEmpty && Platform.isAndroid
                  ? const TextStyle(fontWeight: FontWeight.bold)
                  : null,
              controller: name,
              decoration: Platform.isIOS
                  ? Styles.inputBasicsIos
                  : Styles.inputBasicsAndroid.copyWith(
                      hintText: 'Name',
                      hintStyle: const TextStyle(color: Colors.black45),
                      fillColor: name.text.isNotEmpty
                          ? Colors.grey[300]
                          : Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(
                          color:
                              name.text.isNotEmpty ? Colors.black : Colors.grey,
                          width: name.text.isNotEmpty ? 4 : 2,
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
              style: phone.text.isNotEmpty && Platform.isAndroid
                  ? const TextStyle(fontWeight: FontWeight.bold)
                  : null,
              controller: phone,
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Phone Number is required';
                }

                // Normalize
                final cleaned = value.replaceAll(' ', '');

                // Must start with +971 and be followed by 8 or 9 digits
                if (!RegExp(r'^\+971[0-9]{8,9}$').hasMatch(cleaned)) {
                  return 'Enter a valid UAE number like +97150XXXXXXX';
                }

                // Mobile number check (optional)
                if (!RegExp(r'^\+9715[0-9]{8}$').hasMatch(cleaned)) {
                  return 'Only UAE mobile numbers starting with +9715 are allowed';
                }

                return null;
              },
              decoration: Platform.isIOS
                  ? Styles.inputBasicsIos
                  : Styles.inputBasicsAndroid.copyWith(
                      hintText: 'Phone Number',
                      hintStyle: const TextStyle(color: Colors.black45),
                      fillColor: phone.text.isNotEmpty
                          ? Colors.grey[300]
                          : Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(
                          color: phone.text.isNotEmpty
                              ? Colors.black
                              : Colors.grey,
                          width: phone.text.isNotEmpty ? 4 : 2,
                        ),
                      )),
              onChanged: (value) {}),
          const SizedBox(
            height: 20,
          ),
          const Text('Email Address'),
          const SizedBox(
            height: 5,
          ),
          TextFormField(
              style: email.text.isNotEmpty && Platform.isAndroid
                  ? const TextStyle(fontWeight: FontWeight.bold)
                  : null,
              controller: email,
              readOnly: true,
              decoration: Platform.isIOS
                  ? Styles.inputBasicsIos
                  : Styles.inputBasicsAndroid.copyWith(
                      hintText: 'Phone Number',
                      hintStyle: const TextStyle(color: Colors.black45),
                      fillColor: email.text.isNotEmpty
                          ? Colors.grey[300]
                          : Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(
                          color: email.text.isNotEmpty
                              ? Colors.black
                              : Colors.grey,
                          width: email.text.isNotEmpty ? 4 : 2,
                        ),
                      )),
              onChanged: (value) {}),
          const SizedBox(
            height: 20,
          ),
          if (Platform.isAndroid)
            const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 20,
                ),
                Divider(),
                SizedBox(
                  height: 30,
                )
              ],
            ),
          if (!social)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Current Password'),
                const SizedBox(
                  height: 5,
                ),
                TextFormField(
                    style: password.text.isNotEmpty && Platform.isAndroid
                        ? const TextStyle(fontWeight: FontWeight.bold)
                        : null,
                    controller: password,
                    obscureText: passwordHidden,
                    decoration: Platform.isIOS
                        ? Styles.inputBasicsIos.copyWith(
                            suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    passwordHidden = !passwordHidden;
                                  });
                                },
                                icon: passwordHidden
                                    ? const Icon(Icons.visibility_off)
                                    : const Icon(Icons.visibility)))
                        : Styles.inputBasicsAndroid.copyWith(
                            suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    passwordHidden = !passwordHidden;
                                  });
                                },
                                icon: passwordHidden
                                    ? const Icon(Icons.visibility_off)
                                    : const Icon(Icons.visibility)),
                            hintText: 'Current Password',
                            hintStyle: const TextStyle(color: Colors.black45),
                            fillColor: password.text.isNotEmpty
                                ? Colors.grey[300]
                                : Colors.white,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: BorderSide(
                                color: password.text.isNotEmpty
                                    ? Colors.black
                                    : Colors.grey,
                                width: password.text.isNotEmpty ? 4 : 2,
                              ),
                            )),
                    onChanged: (value) {}),
                const SizedBox(
                  height: 20,
                ),
                const Text('New Password'),
                const SizedBox(
                  height: 5,
                ),
                TextFormField(
                    obscureText: passwordHidden,
                    style: passwordConfirm.text.isNotEmpty && Platform.isAndroid
                        ? const TextStyle(fontWeight: FontWeight.bold)
                        : null,
                    controller: newPassword,
                    decoration: Platform.isIOS
                        ? Styles.inputBasicsIos.copyWith(
                            suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    passwordHidden = !passwordHidden;
                                  });
                                },
                                icon: passwordHidden
                                    ? const Icon(Icons.visibility_off)
                                    : const Icon(Icons.visibility)))
                        : Styles.inputBasicsAndroid.copyWith(
                            suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    passwordHidden = !passwordHidden;
                                  });
                                },
                                icon: passwordHidden
                                    ? const Icon(Icons.visibility_off)
                                    : const Icon(Icons.visibility)),
                            hintText: 'New Password',
                            hintStyle: const TextStyle(color: Colors.black45),
                            fillColor: newPassword.text.isNotEmpty
                                ? Colors.grey[300]
                                : Colors.white,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: BorderSide(
                                color: newPassword.text.isNotEmpty
                                    ? Colors.black
                                    : Colors.grey,
                                width: newPassword.text.isNotEmpty ? 4 : 2,
                              ),
                            )),
                    onChanged: (value) {}),
                const SizedBox(
                  height: 20,
                ),
                const Text('Confirm Password'),
                const SizedBox(
                  height: 5,
                ),
                TextFormField(
                    obscureText: passwordHidden,
                    style: passwordConfirm.text.isNotEmpty && Platform.isAndroid
                        ? const TextStyle(fontWeight: FontWeight.bold)
                        : null,
                    controller: passwordConfirm,
                    decoration: Platform.isIOS
                        ? Styles.inputBasicsIos.copyWith(
                            suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    passwordHidden = !passwordHidden;
                                  });
                                },
                                icon: passwordHidden
                                    ? const Icon(Icons.visibility_off)
                                    : const Icon(Icons.visibility)))
                        : Styles.inputBasicsAndroid.copyWith(
                            suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    passwordHidden = !passwordHidden;
                                  });
                                },
                                icon: passwordHidden
                                    ? const Icon(Icons.visibility_off)
                                    : const Icon(Icons.visibility)),
                            hintText: 'Confirm Password',
                            hintStyle: const TextStyle(color: Colors.black45),
                            fillColor: passwordConfirm.text.isNotEmpty
                                ? Colors.grey[300]
                                : Colors.white,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide: BorderSide(
                                color: passwordConfirm.text.isNotEmpty
                                    ? Colors.black
                                    : Colors.grey,
                                width: passwordConfirm.text.isNotEmpty ? 4 : 2,
                              ),
                            )),
                    onChanged: (value) {}),
              ],
            ),
          const SizedBox(
            height: 40,
          ),
          ElevatedButton(
              style: Styles.iOSButtonStyle,
              onPressed: () async {
                if (password.text.isNotEmpty) {
                  if (passwordConfirm.text != newPassword.text ||
                      passwordConfirm.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          backgroundColor: Colors.red,
                          content: Text(
                            'New password and confirmation are not the same',
                            textAlign: TextAlign.center,
                          )),
                    );

                    return;
                  } else {
                    final response = await authController.updateUser({
                      'name': name.text,
                      'phone': phone.text,
                      'id_lang': 1,
                      'id_location': 1,
                      'signup_source': Platform.isIOS ? 'iphone' : 'android',
                    }, userId);
                    if (response['success'] == true) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            backgroundColor: Colors.green,
                            content: Text(
                              'Informations saved successfully',
                              textAlign: TextAlign.center,
                            )),
                      );
                    }
                  }
                  await authController.updateUser({
                    'name': name.text,
                    'phone': phone.text,
                    'id_lang': 1,
                    'id_location': 1,
                    'signup_source': Platform.isIOS ? 'iphone' : 'android',
                  }, userId);
                }
                final response = await authController.updateUser({
                  'name': name.text,
                  'phone': phone.text,
                  'id_lang': 1,
                  'id_location': 1,
                  'signup_source': Platform.isIOS ? 'iphone' : 'android',
                }, userId);
                print('res: ${name.text} ${phone.text} $response');
                if (response['success'] == true) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        backgroundColor: Colors.green,
                        content: Text(
                          'Informations saved successfully',
                          textAlign: TextAlign.center,
                        )),
                  );
                }
              },
              child: Text(
                Platform.isIOS ? 'Save' : 'SAVE',
                style: Platform.isAndroid
                    ? const TextStyle(fontFamily: 'ArialBold')
                    : null,
              )),
          const SizedBox(
            height: 40,
          ),
          const Text(
              'If you want to remove all you information from WPW, please click the button below. This will send a request to our Admins to process your request.'),
          const SizedBox(
            height: 40,
          ),
          if (Platform.isIOS)
            GestureDetector(
              onTap: () {
                showDeleteAccountDialog(context);
              },
              child: const Text(
                'Delete My Account',
                style: TextStyle(fontSize: 17),
                textAlign: TextAlign.center,
              ),
            ),
          if (Platform.isAndroid)
            OutlinedButton(
                style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.fromLTRB(0, 15, 0, 15),
                    foregroundColor: Colors.black,
                    side: const BorderSide(color: Color(0xffD9D9D9), width: 4)),
                onPressed: () {
                  showDeleteAccountDialog(context);
                },
                child: const Text('DELETE MY ACCOUNT',
                    style: TextStyle(fontFamily: 'ArialBold'))),
          const SizedBox(
            height: 30,
          )
        ],
      ),
    );
  }
}
