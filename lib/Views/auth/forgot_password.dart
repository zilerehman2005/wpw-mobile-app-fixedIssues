// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:wpw/styles.dart';
//
// class ForgotPassword extends StatefulWidget {
//   const ForgotPassword({super.key});
//
//   @override
//   State<ForgotPassword> createState() => _ForgotPasswordState();
// }
//
// class _ForgotPasswordState extends State<ForgotPassword> {
//   final forgotPasswordForm = GlobalKey<FormState>();
//   TextEditingController email = TextEditingController();
//   bool loading = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//         child: Scaffold(
//       resizeToAvoidBottomInset: false,
//       appBar: Platform.isIOS
//           ? AppBar(
//               title: const Text('Forgot Password'),
//               leading: IconButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   icon: const Icon(Icons.arrow_back_ios)),
//             )
//           : null,
//       body: Padding(
//         padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             const SizedBox(
//               height: 40,
//             ),
//             SvgPicture.asset(
//               'assets/images/logo-only.svg',
//             ),
//             const SizedBox(
//               height: 40,
//             ),
//             if (Platform.isAndroid)
//               const Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Text(
//                     'Forgot password',
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                   ),
//                   SizedBox(
//                     height: 20,
//                   )
//                 ],
//               ),
//             Form(
//                 key: forgotPasswordForm,
//                 child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       if (Platform.isIOS) const Text('Email'),
//                       TextFormField(
//                           controller: email,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'Email is required';
//                             }
//                             return null;
//                           },
//                           decoration: Platform.isIOS
//                               ? Styles.inputBasicsIos
//                               : Styles.inputBasicsAndroid.copyWith(
//                                   hintText: 'Email',
//                                   hintStyle: const TextStyle(color: Colors.black45)),
//                           onChanged: (value) {}),
//                       const SizedBox(
//                         height: 25,
//                       ),
//                       ElevatedButton(
//                         onPressed: () async {
//                           if (forgotPasswordForm.currentState!.validate()) {
//                             print(forgotPasswordForm.currentState);
//                           }
//                         },
//                         style: Styles.iOSButtonStyle,
//                         child: loading
//                             ? const SizedBox(
//                                 width: 20,
//                                 height: 20,
//                                 child: CircularProgressIndicator(),
//                               )
//                             : Text(
//                                 Platform.isIOS
//                                     ? 'Reset Password'
//                                     : 'Reset Password'.toUpperCase(),
//                                 style: Platform.isAndroid
//                                     ? const TextStyle(fontFamily: 'ArialBold')
//                                     : null,
//                               ),
//                       ),
//                       const SizedBox(
//                         height: 15,
//                       ),
//                     ]))
//           ],
//         ),
//       ),
//     ));
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wpw/Controllers/auth_controller.dart';
import 'package:wpw/styles.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final forgotPasswordForm = GlobalKey<FormState>();
  AuthController authController = AuthController();
  bool showInstructionalText = false;
  TextEditingController email = TextEditingController();
  bool loading = false;

  Future<void> _sendResetPasswordLink() async {
    if (forgotPasswordForm.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      setState(() {
        loading = true;
        showInstructionalText = false;
      });
      try {
        final result = await authController.sendResetPasswordLink(email.text);

        if (mounted) {
          setState(() {
            loading = false;
            showInstructionalText = true;
          });
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            loading = false;
            showInstructionalText = true;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('An error occurred. Please try again.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: Platform.isIOS
            ? AppBar(
                title: const Text('Forgot Password'),
                leading: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back_ios),
                ),
              )
            : null,
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              SvgPicture.asset('assets/images/logo-only.svg'),
              const SizedBox(height: 40),
              if (Platform.isAndroid)
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Forgot password',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              Form(
                key: forgotPasswordForm,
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
                              hintStyle: const TextStyle(color: Colors.black45),
                            ),
                      onChanged: (value) {},
                    ),
                    const SizedBox(height: 25),
                    ElevatedButton(
                      onPressed: _sendResetPasswordLink,
                      style: Styles.iOSButtonStyle,
                      child: loading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(),
                            )
                          : Text(
                              Platform.isIOS
                                  ? 'Reset Password'
                                  : 'Reset Password'.toUpperCase(),
                              style: Platform.isAndroid
                                  ? const TextStyle(fontFamily: 'ArialBold')
                                  : null,
                            ),
                    ),
                    const SizedBox(height: 65),
                    if (showInstructionalText)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            Platform.isIOS
                                ? 'If an account with email you entered exists, instructions to reset password should arrive shortly into your inbox!'
                                : 'If an account with email you \nentered exists, instructions to reset password should arrive shortly \ninto your inbox!',
                            textAlign: Platform.isIOS
                                ? TextAlign.justify
                                : TextAlign.center,
                            style: TextStyle(
                              fontFamily: Platform.isIOS ? 'SFPro' : 'Poppins',
                              color: const Color(0xff00B2E0),
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          )
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
