import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AboutUsBloc extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String content;

  const AboutUsBloc(
      {super.key,
      required this.image,
      required this.title,
      required this.subtitle,
      required this.content});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Lottie.asset(image, width: 125),
        Text(
          title,
          style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xffe5e5e5)),
        ),
        Text(
          subtitle,
          style: Platform.isIOS
              ? const TextStyle(
                  fontFamily: 'SFProHeavy',
                  fontSize: 16,
                )
              : const TextStyle(
                  fontFamily: 'PoppinsBold',
                  fontSize: 16,
                ),
        ),
        const SizedBox(
          height: 20,
        ),
        Text(content),
        const SizedBox(
          height: 40,
        ),
      ],
    );
  }
}
