import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wpw/Views/Components/about_us_bloc.dart';
import 'package:wpw/Views/Components/bottom_navigation.dart';
import 'package:wpw/Views/Components/menu.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('About Us'), actions: [
        Builder(
          builder: (context) => IconButton(
            onPressed: () {
              Scaffold.of(context).openEndDrawer();
            },
            icon: const Icon(Icons.menu),
          ),
        )
      ]),
      bottomNavigationBar: BottomNavigation(),
      body: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
          child: SingleChildScrollView(
            child: Row(
              children: [
                Column(
                  children: [
                    SvgPicture.asset('assets/images/about-final.svg'),
                  ],
                ),
                const Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.topStart,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 30,
                          ),
                          AboutUsBloc(
                              image: 'assets/images/about_us_A.json',
                              title: 'January 2024',
                              subtitle: 'A splash of inspiration',
                              content:
                                  'Our journey began with a splash of inspiration! Two minds, each with unique expertise, came together with a shared vision: to redefine painting services in the UAE.'),
                          AboutUsBloc(
                              image: 'assets/images/about_us_B.json',
                              title: 'March 2024',
                              subtitle: 'A Brush with Destiny',
                              content:
                                  'Our founders, Zubair Ali, a seasoned painting expert with a brush that could weave magic on walls, and Karim Hachani, a tech-savvy innovator in the world of online services, joined forces. Together, they set out to create something truly extraordinary.'),
                          AboutUsBloc(
                              image: 'assets/images/about_us_C.json',
                              title: 'May 2024',
                              subtitle: 'Colors of Collaboration',
                              content:
                                  'With a palette of ideas and a commitment to excellence, our team came together. Each member brought their own unique hue to the canvas, creating a vibrant tapestry of skills and passion.'),
                          AboutUsBloc(
                              image: 'assets/images/about_us_D.json',
                              title: 'July 2024',
                              subtitle: 'Painting the Future',
                              content:
                                  'As the sun sets on traditional painting services, we stand at the dawn of a new era. We\'re not just painting walls; we\'re painting the future of the industry. Our innovative approach and dedication to quality set us apart.'),
                          AboutUsBloc(
                              image: 'assets/images/about_us_E.json',
                              title: 'September 2024',
                              subtitle: 'Painting the Town,\nOne Wall at Time',
                              content:
                                  'With brushes in hand and hearts full of determination, we set out to paint the town. Our mission? To transform spaces, uplift spirits, and spread joy with every stroke.'),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          )),
      endDrawer: Menu(),
    ));
  }
}
