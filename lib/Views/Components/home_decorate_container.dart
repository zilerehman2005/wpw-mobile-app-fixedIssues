import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeDecorateContainer extends StatelessWidget {
  final String image;
  final String title;
  final String subTitle1;
  final String subTitle2;

  const HomeDecorateContainer(
      {super.key,
      required this.image,
      required this.title,
      required this.subTitle1,
      required this.subTitle2});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border:
            Border.all(color: Colors.black, width: 1, style: BorderStyle.solid),
        borderRadius: const BorderRadius.all(Radius.circular(15)),
      ),
      child: Container(
        width: 390,
        height: 220,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              image,
              height: 30,
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 14.0,
                    color: Colors.black,
                  ),
                  children: [
                    TextSpan(
                        text: subTitle1,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        )),
                    TextSpan(text: subTitle2),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
