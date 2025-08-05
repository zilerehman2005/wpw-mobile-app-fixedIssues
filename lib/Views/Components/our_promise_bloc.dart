import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';

class OurPromiseBloc extends StatelessWidget {
  final Color color;
  final String image;
  final String title;
  final String subtitle;
  final String content;

  const OurPromiseBloc(
      {super.key,
      required this.color,
      required this.image,
      required this.title,
      required this.subtitle,
      required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 40, 15, 50),
        child: Column(
          children: [
            Lottie.asset(image, width: 75),
            const SizedBox(
              height: 20,
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black45),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              subtitle,
              style: Platform.isIOS
                  ? const TextStyle(fontSize: 16, fontFamily: 'SFProHeavy')
                  : const TextStyle(fontSize: 16, fontFamily: 'PoppinsBold'),
            ),
            const SizedBox(
              height: 15,
            ),
            Text(
              content,
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}
