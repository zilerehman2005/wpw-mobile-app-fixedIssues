import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:wpw/Controllers/auth_controller.dart';
import 'package:uuid/uuid.dart';
import 'package:wpw/styles.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final registerForm = GlobalKey<FormState>();
  AuthController authController = AuthController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  var uuid = const Uuid();
  bool isLoading = false;
  bool isLoadingGoogle = false;
  bool isLoadingFacebook = false;
  bool passwordHidden = true;
  bool confirmPasswordHidden = true;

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
      if (account != null) {
        authController.register({
          'name': account.displayName,
          'email': account.email,
          'password': '',
          'signup_source': Platform.isIOS ? 'iphone' : 'android',
          'id_lang': 1,
          'id_location': 1,
          'mobile_uid': account.id,
          'withToken': true,
          'social': 1,
        }, context, false, () {
          setState(() {
            isLoading = false;
          });
        });
        setState(() {
          isLoadingGoogle = false;
        });
      }
    } catch (error) {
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
        authController.register({
          'email': userData['email'],
          'name': userData['name'],
          'password': '',
          'signup_source': Platform.isIOS ? 'iphone' : 'android',
          'id_lang': 1,
          'id_location': 1,
          'mobile_uid': userData['id'],
          'withToken': true,
          'social': 1,
        }, context, false, () {
          setState(() {
            isLoading = false;
          });
        });
        setState(() {
          isLoadingFacebook = false;
        });
      }

      setState(() {
        isLoadingFacebook = false;
      });
    } catch (e) {
      print('Error: $e');
      setState(() {
        isLoadingFacebook = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          appBar: Platform.isIOS
              ? AppBar(
                  title: Text('Sign Up'),
                )
              : null,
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
                        height: 30,
                      ),
                      SvgPicture.asset(
                        'assets/images/logo-only.svg',
                      ),
                      const SizedBox(
                        height: 45,
                      ),
                      if (Platform.isAndroid)
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Sign up',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            SizedBox(
                              height: 20,
                            )
                          ],
                        ),
                      Form(
                          key: registerForm,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (Platform.isIOS) Column(
                                children: [
                                  const Text('Email'),
                                  SizedBox(height: 5,),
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
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  vertical: 10, horizontal: 10),
                                          hintText: 'Email',
                                          hintStyle: const TextStyle(
                                              color: Colors.black45,
                                              fontSize: 14)),
                                  onChanged: (value) {}),
                              const SizedBox(
                                height: 20,
                              ),
                              if (Platform.isIOS) const Column(
                                children: [
                                  Text('Password'),
                                  SizedBox(height: 5,),
                                ],
                              ),
                              TextFormField(
                                  obscureText: passwordHidden,
                                  controller: password,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Password is required';
                                    }
                                    return null;
                                  },
                                  decoration: Platform.isIOS
                                      ? Styles.inputBasicsIos.copyWith(
                                          suffixIcon: IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  passwordHidden =
                                                      !passwordHidden;
                                                });
                                              },
                                              icon: passwordHidden
                                                  ? const Icon(
                                                      Icons.visibility_off)
                                                  : const Icon(
                                                      Icons.visibility)),
                                        )
                                      : Styles.inputBasicsAndroid.copyWith(
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  vertical: 10, horizontal: 10),
                                          suffixIcon: IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  passwordHidden =
                                                      !passwordHidden;
                                                });
                                              },
                                              icon: passwordHidden
                                                  ? const Icon(
                                                      Icons.visibility_off)
                                                  : const Icon(
                                                      Icons.visibility)),
                                          hintText: 'Password',
                                          hintStyle: const TextStyle(
                                              color: Colors.black45,
                                              fontSize: 14)),
                                  onChanged: (value) {}),
                              const SizedBox(
                                height: 20,
                              ),
                              if (Platform.isIOS)
                                const Column(
                                  children: [
                                    Text('Confirm Password'),
                                    SizedBox(height: 5,),
                                  ],
                                ),
                              TextFormField(
                                  obscureText: confirmPasswordHidden,
                                  controller: confirmPassword,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Password confirmation is required';
                                    }
                                    return null;
                                  },
                                  decoration: Platform.isIOS
                                      ? Styles.inputBasicsIos.copyWith(
                                          suffixIcon: IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  confirmPasswordHidden =
                                                      !confirmPasswordHidden;
                                                });
                                              },
                                              icon: confirmPasswordHidden
                                                  ? const Icon(
                                                      Icons.visibility_off)
                                                  : const Icon(
                                                      Icons.visibility)),
                                        )
                                      : Styles.inputBasicsAndroid.copyWith(
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  vertical: 10, horizontal: 10),
                                          suffixIcon: IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  confirmPasswordHidden =
                                                      !confirmPasswordHidden;
                                                });
                                              },
                                              icon: confirmPasswordHidden
                                                  ? const Icon(
                                                      Icons.visibility_off)
                                                  : const Icon(
                                                      Icons.visibility)),
                                          hintText: 'Confirm Password',
                                          hintStyle: const TextStyle(
                                              color: Colors.black45,
                                              fontSize: 14)),
                                  onChanged: (value) {}),
                              const SizedBox(
                                height: 20,
                              ),
                              ElevatedButton(
                                  style: Styles.iOSButtonStyle,
                                  onPressed: !isLoading
                                      ? () {
                                          {
                                            if (registerForm.currentState!
                                                .validate()) {
                                              if (password.text !=
                                                  confirmPassword.text) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                      backgroundColor:
                                                          Colors.red,
                                                      content: Text(
                                                        'Passwords does not match',
                                                        textAlign:
                                                            TextAlign.center,
                                                      )),
                                                );
                                                return;
                                              }
                                              setState(() {
                                                isLoading = true;
                                              });

                                              authController.register({
                                                'email': email.text,
                                                'password': password.text,
                                                'signup_source': Platform.isIOS
                                                    ? 'iphone'
                                                    : 'android',
                                                'id_lang': 1,
                                                'id_location': 1,
                                                'mobile_uid':
                                                    uuid.v4().toString(),
                                                'withToken': true,
                                                'social': 0,
                                              }, context, false, () {
                                                setState(() {
                                                  isLoading = false;
                                                });
                                              });
                                            }
                                          }
                                        }
                                      : null,
                                  child: !isLoading
                                      ? Text(
                                          Platform.isIOS
                                              ? 'Sign up'
                                              : 'Sign up'.toUpperCase(),
                                          style: Platform.isAndroid
                                              ? const TextStyle(
                                                  fontFamily: 'ArialBold')
                                              : null,
                                        )
                                      : const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(),
                                        )),
                              const SizedBox(
                                height: 25,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text("Already have an account ?",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w800)),
                                  const SizedBox(width: 5),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.pushNamed(context, '/login');
                                    },
                                    child: const Text(
                                      'Login',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xff00B2E0)),
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 45,
                              ),
                              const Center(
                                child: Text('Or sign up with'),
                              ),
                              const SizedBox(
                                height: 25,
                              ),
                              OutlinedButton(
                                  onPressed: !isLoadingGoogle
                                      ? () {
                                          googleSignIn();
                                        }
                                      : null,
                                  style: OutlinedButton.styleFrom(
                                      alignment: Alignment.center,
                                      foregroundColor: Colors.black,
                                      minimumSize:
                                          const Size(double.infinity, 50),
                                      side: const BorderSide(
                                        color: Color(
                                            0XffE0E0E0), // Set border color
                                        width: 1.0, // Set border width
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      )),
                                  child: !isLoadingGoogle
                                      ? Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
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
                                        color: Color(
                                            0XffE0E0E0), // Set border color
                                        width: 1.0, // Set border width
                                      ),
                                      minimumSize:
                                          const Size(double.infinity, 50),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      )),
                                  child: !isLoadingFacebook
                                      ? Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Platform.isIOS?Image.asset('assets/images/facebook_ios.png',scale: 1.8,):
                                            SvgPicture.asset(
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
                          )),
                      const SizedBox(
                        height: 30,
                      )
                    ],
                  ),
                ),
              ))),
    );
  }
}
