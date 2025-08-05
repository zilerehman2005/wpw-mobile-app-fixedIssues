import 'dart:io';

import 'package:flutter/material.dart';
import 'package:wpw/Views/Components/our_promise_bloc.dart';

import 'Components/bottom_navigation.dart';
import 'Components/menu.dart';

class OurPromise extends StatelessWidget {
  const OurPromise({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Our Promise',
            style: Platform.isAndroid
                ? const TextStyle(
                    fontFamily: 'PoppinsBold',
                  )
                : null,
          ),
          actions: [
            Builder(
              builder: (context) => IconButton(
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                },
                icon: const Icon(Icons.menu),
              ),
            )
          ]),
      bottomNavigationBar: const BottomNavigation(),
      body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                OurPromiseBloc(
                  color: const Color(0xffFDE227),
                  image: 'assets/images/our_promise_A.json',
                  title: 'Attention to Detail'.toUpperCase(),
                  subtitle: 'From Brushstroke to Finish',
                  content:
                      'We believe that it\'s the little things that make a big difference. That\'s why we pay meticulous attention to every detail, from surface preparation to the final coat, ensuring a flawless finish every time.',
                ),
                const SizedBox(
                  height: 10,
                ),
                OurPromiseBloc(
                  color: const Color(0xffEF89B0),
                  image: 'assets/images/our_promise_B.json',
                  title: 'Sustainability'.toUpperCase(),
                  subtitle: 'Painting Green',
                  content:
                      'We\'re passionate about our planet. That\'s why we use eco-friendly paints and practices that minimize our environmental footprint. With us, you can enjoy a beautiful space without compromising on sustainability.',
                ),
                const SizedBox(
                  height: 10,
                ),
                OurPromiseBloc(
                  color: const Color(0xff65BCA4),
                  image: 'assets/images/our_promise_C.json',
                  title: 'Ease of Use'.toUpperCase(),
                  subtitle: 'Painting Made Simple',
                  content:
                      "We understand that painting can be daunting. That's why we've streamlined our process to make it as easy and hassle-free as possible. From booking to completion, we're with you every step of the way.",
                ),
                const SizedBox(
                  height: 10,
                ),
                OurPromiseBloc(
                  color: const Color(0xff917DB5),
                  image: 'assets/images/our_promise_D.json',
                  title: 'Timeliness and Speed'.toUpperCase(),
                  subtitle: 'Painting at the Speed of Life',
                  content:
                      "Your time is precious, and we respect that. Our efficient team works swiftly without compromising on quality, delivering exceptional results in a timely manner.",
                ),
                const SizedBox(
                  height: 10,
                ),
                OurPromiseBloc(
                  color: Color(0xff00B2E0),
                  image: 'assets/images/our_promise_E.json',
                  title: 'Quality'.toUpperCase(),
                  subtitle: 'Painting with Excellence',
                  content:
                      "We believe in using only the best. From premium paints to skilled painters, we're committed to delivering a service that exceeds expectations, every time.",
                ),
                const SizedBox(
                  height: 10,
                ),
                OurPromiseBloc(
                  color: const Color(0xffFCC954),
                  image: 'assets/images/our_promise_F.json',
                  title: 'Innovation'.toUpperCase(),
                  subtitle: 'Painting the Future',
                  content:
                      "We're not just painting walls; we're painting the future of the industry. With a spirit of innovation, we continuously seek new ways to improve our services and exceed customer expectations.",
                ),
                const SizedBox(
                  height: 10,
                ),
                OurPromiseBloc(
                  color: const Color(0xff86BE54),
                  image: 'assets/images/our_promise_G.json',
                  title: 'Transparency'.toUpperCase(),
                  subtitle: 'Painting with Integrity',
                  content:
                      "Honesty and transparency are at the heart of everything we do. We believe in clear communication, fair pricing, and keeping our customers informed every step of the way.",
                ),
                const SizedBox(
                  height: 10,
                ),
                OurPromiseBloc(
                  color: const Color(0xffF0959A),
                  image: 'assets/images/our_promise_H.json',
                  title: 'Customer-Centric'.toUpperCase(),
                  subtitle: 'Painting for You',
                  content:
                      "Your satisfaction is our priority. We listen to your needs, tailor our services to your preferences, and go above and beyond to ensure you're delighted with the results.",
                ),
                const SizedBox(
                  height: 10,
                ),
                OurPromiseBloc(
                  color: const Color(0xffC68CBC),
                  image: 'assets/images/our_promise_I.json',
                  title: 'Community Engagement'.toUpperCase(),
                  subtitle: 'Painting Together',
                  content:
                      "We're more than just a painting company; we're members of the community. Through partnerships, sponsorships, and volunteer efforts, we strive to give back and make a positive impact.",
                ),
                const SizedBox(
                  height: 10,
                ),
                OurPromiseBloc(
                  color: Color(0xff50BBBE),
                  image: 'assets/images/our_promise_J.json',
                  title: 'Continuous Improvement'.toUpperCase(),
                  subtitle: 'Painting for Tomorrow',
                  content:
                      "We're always learning, growing, and evolving. Through ongoing training, feedback, and reflection, we're committed to continuous improvement, ensuring that we always deliver the best possible service.",
                ),
                const SizedBox(
                  height: 30,
                ),
              ],
            ),
          )),
      endDrawer: const Menu(),
    ));
  }
}
