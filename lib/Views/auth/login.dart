import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:wpw/Controllers/auth_controller.dart';
import 'package:wpw/styles.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final loginForm = GlobalKey<FormState>();
  bool loading = false;
  AuthController authController = AuthController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool isLoadingGoogle = false;
  bool isLoadingFacebook = false;
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
      'profile',
    ],
  );

  Future<void> googleSignIn() async {
    try {
      setState(() {
        isLoadingGoogle = true;
      });
      await _googleSignIn.signOut();
      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      setState(() {
        isLoadingGoogle = false;
      });
      print('account, $account');
      if (account != null) {
        await authController.socialLogin({
          'mobile_uid': account.id,
          'name': account.displayName,
          'email': account.email,
          'password': '',
          'signup_source': Platform.isIOS ? 'iphone' : 'android',
          'id_lang': 1,
          'id_location': 1,
          'withToken': true,
          'social': 1,
        }, context);
        setState(() {
          isLoadingGoogle = false;
        });
      }
    } catch (error) {
      print('error, $error');

      setState(() {
        isLoadingGoogle = false;
      });
    }
  }

  Future<void> facebookSignIn() async {
    try {
      setState(() {
        isLoadingFacebook = true;
      });
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      if (result.status == LoginStatus.success) {
        final userData = await FacebookAuth.instance.getUserData(
          fields: "name,email,id",
        );
        await authController.socialLogin({
          'mobile_uid': userData['id'],
          'name': userData['name'],
          'email': userData['email'],
          'password': '',
          'signup_source': Platform.isIOS ? 'iphone' : 'android',
          'id_lang': 1,
          'id_location': 1,
          'withToken': true,
          'social': 1,
        }, context);
        setState(() {
          isLoadingFacebook = false;
        });
      }

      setState(() {
        isLoadingFacebook = false;
      });
    } catch (e) {
      setState(() {
        isLoadingFacebook = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // final localizations = AppLocalizations.of(context);
    // print('localization $localizations');
    // print('hello?? ${localizations?.hello}');
    return SafeArea(
        child: Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: Platform.isIOS
          ? AppBar(
              automaticallyImplyLeading: false,
              title: const Text('Log In'),
              leading: IconButton(
                  onPressed: () {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                        '/getting-started', (route) => false);
                  },
                  icon: const Icon(Icons.arrow_back_ios)),
            )
          : null,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SvgPicture.asset(
              'assets/images/logo-only.svg',
            ),
            const SizedBox(
              height: 25,
            ),
            if (Platform.isAndroid)
              const Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Login',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(
                    height: 20,
                  )
                ],
              ),
            Form(
                key: loginForm,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (Platform.isIOS)
                      const Column(
                        children: [
                          Text('Email'),
                          SizedBox(
                            height: 5,
                          ),
                        ],
                      ),
                    TextFormField(
                        controller: email,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Email is required';
                          }
                          return null;
                        },
                        decoration: Platform.isIOS
                            ? Styles.inputBasicsIos
                            : Styles.inputBasicsAndroid.copyWith(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                hintText: 'Email',
                                hintStyle: const TextStyle(
                                    color: Colors.black45, fontSize: 14)),
                        onChanged: (value) {}),
                    if (Platform.isIOS)
                      const Column(
                        children: [
                          SizedBox(
                            height: 20,
                          ),
                          Text('Password'),
                          SizedBox(
                            height: 5,
                          ),
                        ],
                      )
                    else
                      const SizedBox(
                        height: 20,
                      ),
                    TextFormField(
                      controller: password,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password is required';
                        }
                        return null;
                      },
                      decoration: Platform.isIOS
                          ? Styles.inputBasicsIos
                          : Styles.inputBasicsAndroid.copyWith(
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 10),
                              hintText: 'Password',
                              hintStyle: const TextStyle(
                                  color: Colors.black45, fontSize: 14)),
                      onChanged: (value) {},
                      obscureText: true,
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        if (loginForm.currentState!.validate()) {
                          FocusManager.instance.primaryFocus?.unfocus();
                          setState(() {
                            loading = true;
                          });
                          Map<String, dynamic> res = await authController.login(
                              email.text, password.text);
                          setState(() {
                            loading = false;
                          });
                          if (res['success'] == true) {
                            Navigator.pushReplacementNamed(context, '/home');
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  backgroundColor: Colors.red,
                                  content: Text(
                                    res['message'] ?? 'Wrong Email or password',
                                    textAlign: TextAlign.center,
                                  )),
                            );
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
                              Platform.isIOS ? 'Login' : 'LOGIN',
                              style: Platform.isAndroid
                                  ? const TextStyle(fontFamily: 'ArialBold')
                                  : null,
                            ),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/forgot-password');
                        },
                        child: const Text(
                          'Forgot password?',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account ?",
                            style: TextStyle(fontWeight: FontWeight.w800)),
                        const SizedBox(width: 5),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/register');
                          },
                          child: const Text(
                            'Sign up',
                            style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: Color(0xff00B2E0)),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 75,
                    ),
                    const Center(
                      child: Text('Or login with'),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    OutlinedButton(
                        onPressed: () {
                          googleSignIn();
                        },
                        style: OutlinedButton.styleFrom(
                            alignment: Alignment.center,
                            foregroundColor: Colors.black,
                            minimumSize: const Size(double.infinity, 50),
                            side: const BorderSide(
                              color: Color(0XffE0E0E0), // Set border color
                              width: 1.0, // Set border width
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            )),
                        child: !isLoadingGoogle
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    'assets/images/google.svg',
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const Text('Google')
                                ],
                              )
                            : const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(),
                              )),
                    const SizedBox(
                      height: 25,
                    ),
                    OutlinedButton(
                        onPressed: !isLoadingFacebook
                            ? () {
                                facebookSignIn();
                              }
                            : null,
                        style: OutlinedButton.styleFrom(
                            alignment: Alignment.center,
                            foregroundColor: Colors.black,
                            side: const BorderSide(
                              color: Color(0XffE0E0E0), // Set border color
                              width: 1.0, // Set border width
                            ),
                            minimumSize: const Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            )),
                        child: !isLoadingFacebook
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Platform.isIOS
                                      ? Image.asset(
                                          'assets/images/facebook_ios.png',
                                          scale: 1.8,
                                        )
                                      : SvgPicture.asset(
                                          'assets/images/facebook_android.svg',
                                        ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const Text('Facebook')
                                ],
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
    ));
  }
}
