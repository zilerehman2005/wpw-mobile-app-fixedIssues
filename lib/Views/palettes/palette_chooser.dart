import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Views/palettes/color_detail_screen.dart';
import 'package:wpw/globals.dart' as globals;
import 'package:wpw/styles.dart';

class PaletteChooser extends StatefulWidget {
  final String packageName;
  final int colorToPick;

  const PaletteChooser({super.key, required this.packageName, required this.colorToPick});

  @override
  State<PaletteChooser> createState() => _PaletteChooserState();
}

class _PaletteChooserState extends State<PaletteChooser> {
  Styles styles = Styles();
  int? index;
  String selectedColor = '';
  String selectedVariant = '';
  String variantName = '';
  int? variantIndex;
  int? recommendedIndex;
  dynamic recommendedColors;
  List<dynamic>? shades;
  bool isShowingAll = false;
  bool showRecommended = false;
  int colorNumber = 1;
  List<Map<String, String>> colors = [];

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(
              height: 50,
            ),
            const Center(
              child: Text('Select a color palettes:'),
            ),
            /** Color palette choose **/
            if (!showRecommended)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(
                    height: 35,
                  ),
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10, // horizontal spacing
                      runSpacing: 10, // vertical spacing
                      children: (packageController.colorPalette[widget.packageName]['colors'] as List)
                          .asMap()
                          .entries
                          .map<Widget>((entry) {
                        int indexe = entry.key;
                        var color = entry.value;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedColor = color['name'];
                              index = indexe;
                              shades = color['shades'];
                              selectedVariant = '';
                              isShowingAll=false;
                            });
                          },
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: styles.hexToColor(color['code']),
                              shape: BoxShape.circle,
                              border: Border.all(width:index == indexe?1:0,color:index == indexe? Colors.black:Colors.transparent),
                            ),
                            child: index == indexe ? Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.asset(
                                'assets/images/check.svg',
                              ),
                            ) : null,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Text(
                    selectedColor,
                    style: Platform.isIOS
                        ? const TextStyle(fontFamily: 'SFProHeavy', fontSize: 16)
                        : const TextStyle(fontFamily: 'PoppinsBold', fontSize: 16),
                    textAlign: TextAlign.center,
                  ),

                  if (shades != null)
                    Column(
                      children: [
                        const Center(
                          child: Text('Select your color:'),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          // Disable ListView scrolling
                          itemCount: isShowingAll
                              ? (shades!.length / 2).ceil()
                              : min((shades!.length / 2).ceil(), 4) + (shades!.length > 8 ? 1 : 0),
                          // Calculate number of rows needed
                          itemBuilder: (context, rowIndex) {
                            if (!isShowingAll && rowIndex == 4 && shades!.length > 8) {
                              return Center(
                                child: TextButton.icon(
                                  icon: const Icon(Icons.add,color: Colors.black,),
                                  label: Text(Platform.isIOS?'Load More':'Load more',style: const TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 12),),
                                  onPressed: () {
                                    setState(() {
                                      isShowingAll = true;
                                    });
                                  },

                                ),
                              );
                            }

                            // Calculate the indices for this row
                            final firstIndex = rowIndex * 2;
                            final secondIndex = firstIndex + 1;

                              return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,

                              // Center the items
                              children: [
                                // First item
                                GestureDetector(
                                  onTap: () {
                                    // Navigate to color detail screen
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ColorDetailScreen(
                                          colorData: shades![firstIndex],
                                          allShades: shades!,
                                          currentIndex: firstIndex,
                                          onColorSelected: (selectedColor) {
                                            setState(() {
                                              selectedVariant = selectedColor['code'];
                                              if (widget.colorToPick == 1) {
                                                colors = [];
                                                colors.add({selectedColor['name']: selectedColor['code']});
                                                return;
                                              }

                                              if (colors.isEmpty) {
                                                colors.add({selectedColor['name']: selectedColor['code']});
                                              } else {
                                                if (!colors.any((map) => map.containsValue(selectedColor['code']))) {
                                                  if (colors.length < widget.colorToPick) {
                                                    colors.add({selectedColor['name']: selectedColor['code']});
                                                  }
                                                } else {
                                                  int indexToRemove = colors
                                                      .indexWhere((map) => map.containsValue(selectedColor['code']));

                                                  if (indexToRemove != -1) {
                                                    colors.removeAt(indexToRemove);
                                                  }
                                                }
                                              }
                                            });
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: colors.any((map) => map.containsValue(shades![firstIndex]['code']))
                                                ? Colors.black
                                                : Colors.black12,
                                            width: Platform.isIOS
                                                ? colors.any((map) => map.containsValue(shades![firstIndex]['code']))
                                                    ? 1
                                                    : 1
                                                : colors.any((map) => map.containsValue(shades![firstIndex]['code']))
                                                    ? 4
                                                    : 1),
                                        borderRadius: BorderRadius.circular(15),
                                        color: styles.hexToColor(shades![firstIndex]['code'])),
                                    width: MediaQuery.of(context).size.width*0.42,
                                    // Set your desired width
                                    height: 100,
                                    // Set your desired height
                                    margin: const EdgeInsets.all(5),
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          Text(shades![firstIndex]['name']),
                                          Text(
                                            shades![firstIndex]['code'],
                                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                // Second item (if it exists)
                                if (secondIndex < shades!.length)
                                  GestureDetector(
                                    onTap: () {
                                      // Navigate to color detail screen
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ColorDetailScreen(
                                            colorData: shades![secondIndex],
                                            allShades: shades!,
                                            currentIndex: secondIndex,
                                            onColorSelected: (selectedColor) {
                                              setState(() {
                                                selectedVariant = selectedColor['code'];
                                                if (widget.colorToPick == 1) {
                                                  colors = [];
                                                  colors.add({selectedColor['name']: selectedColor['code']});
                                                  return;
                                                }

                                                if (colors.isEmpty) {
                                                  colors.add({selectedColor['name']: selectedColor['code']});
                                                } else {
                                                  if (!colors.any((map) => map.containsValue(selectedColor['code']))) {
                                                    if (colors.length < widget.colorToPick) {
                                                      colors.add({selectedColor['name']: selectedColor['code']});
                                                    }
                                                  } else {
                                                    int indexToRemove = colors
                                                        .indexWhere((map) => map.containsValue(selectedColor['code']));

                                                    if (indexToRemove != -1) {
                                                      colors.removeAt(indexToRemove);
                                                    }
                                                  }
                                                }
                                              });
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                              color:
                                                  colors.any((map) => map.containsValue(shades![secondIndex]['code']))
                                                      ? Colors.black
                                                      : Colors.black12,
                                              width: Platform.isIOS
                                                  ? colors.any((map) => map.containsValue(shades![secondIndex]['code']))
                                                      ? 1
                                                      : 1
                                                  : colors.any((map) => map.containsValue(shades![secondIndex]['code']))
                                                      ? 4
                                                      : 1),
                                          borderRadius: BorderRadius.circular(15),
                                          color: styles.hexToColor(shades![secondIndex]['code'])),
                                      width:  MediaQuery.of(context).size.width*0.42,
                                      height: 100,
                                      margin: const EdgeInsets.all(10),
                                      child: Padding(
                                        padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            Text(shades![secondIndex]['name']),
                                            Text(
                                              shades![secondIndex]['code'],
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                        if (colors.isNotEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(
                                height: 40,
                              ),
                               Divider(
                                thickness:Platform.isIOS? 1:2,
                                 color: Colors.black,

                              ),
                              const SizedBox(
                                height: 40,
                              ),
                              const Text('Selected colors'),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: (colors.length / 2).ceil(),
                                // Number of rows
                                itemBuilder: (context, rowIndex) {
                                  final firstIndex = rowIndex * 2;
                                  final secondIndex = firstIndex + 1;

                                  String key1 = colors[firstIndex].keys.first;
                                  String value1 = colors[firstIndex].values.first;


                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      // First item (always exists)
                                      Stack(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(color: Colors.black12),
                                              borderRadius: BorderRadius.circular(15),
                                              color: styles.hexToColor(value1),
                                            ),
                                            width:  MediaQuery.of(context).size.width*0.42,
                                            height: 100,
                                            margin: const EdgeInsets.symmetric(vertical: 5),
                                            child: Padding(
                                              padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                                  Text(key1),
                                                  Text(
                                                    value1,
                                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: 12,
                                            right: 10,
                                            child: GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  colors.removeAt(firstIndex);
                                                });
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.all(2),
                                                decoration: BoxDecoration(
                                                  color: Colors.white.withOpacity(0.7),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(Icons.close, size: 18, color: Colors.black),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      // Second item (only if index is valid)
                                      if (secondIndex < colors.length)
                                        Stack(
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(color: Colors.black12),
                                                borderRadius: BorderRadius.circular(15),
                                                color: styles.hexToColor(colors[secondIndex].values.first),
                                              ),
                                              width:  MediaQuery.of(context).size.width*0.42,
                                              height: 100,
                                              margin: const EdgeInsets.all(10),
                                              child: Padding(
                                                padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.end,
                                                  children: [
                                                    Text(colors[secondIndex].keys.first),
                                                    Text(
                                                      colors[secondIndex].values.first,
                                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              top: 10,
                                              right: 15,
                                              child: GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    colors.removeAt(secondIndex);
                                                  });
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets.all(2),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white.withOpacity(0.7),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: const Icon(Icons.close, size: 18, color: Colors.black),
                                                ),
                                              ),
                                            ),
                                          ],
                                        )
                                      else
                                        Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(color:widget.colorToPick>1? Colors.black12:Colors.white),
                                            borderRadius: BorderRadius.circular(15),
                                            color: Colors.white,
                                          ),
                                          width:  MediaQuery.of(context).size.width*0.42,
                                          height: 100,
                                          margin: const EdgeInsets.all(10),
                                          child: const Padding(
                                            padding: EdgeInsets.fromLTRB(10, 0, 0, 0),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                               
                                              ],
                                            ),
                                          ),
                                        )
                                      // Empty space for alignment
                                    ],
                                  );
                                },
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              ElevatedButton(

                                  style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          colors.length < widget.colorToPick ?  Colors.black45 : Colors.black,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
                                      minimumSize: const Size(double.infinity, 40),
                                      elevation: 0),

                                  onPressed: () {
                                    if(colors.length < widget.colorToPick)
                                      {
                                        return;
                                      }
                                    packageController.replaceColors(widget.packageName, colors);
                                    Navigator.popAndPushNamed(context, '/orders/choose-package');
                                  },
                                  child: Platform.isIOS
                                      ? const Text('Continue')
                                      : Text(
                                          'Continue'.toUpperCase(),
                                          style: Styles.androidButtonTextStyle,
                                        )),
                              const SizedBox(
                                height: 30,
                              ),


                            ],

                          )
                      ],
                    ),
                ],
              )
            else
              Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  OutlinedButton(
                    onPressed: () {
                      setState(() {
                        showRecommended = false;
                        recommendedIndex = null;
                        recommendedColors = null;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
                        minimumSize: const Size(double.infinity, 40),
                        elevation: 0,
                        side:  BorderSide(width:Platform.isIOS?1: 4,  color: Color(0xffD9D9D9))),
                    child:  Text(Platform.isIOS?'View Color Palettes':"VIEW COLOR PALETTES",  style: Platform.isAndroid
                        ? const TextStyle(fontFamily: 'ArialBold')
                        : null,),
                  ),
                ],
              ),
            /** End palette choose **/
            const SizedBox(
              height: 20,
            ),

            if (recommendedIndex != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(
                    height: 30,
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
                          minimumSize: const Size(double.infinity, 40),
                          elevation: 0),
                      onPressed: () {
                        colors = [];
                        for (int i = 0; i < recommendedColors.length; i++) {
                          colors.add({recommendedColors[i]['name']: recommendedColors[i]['hex']});
                        }
                        packageController.replaceColors(widget.packageName, colors);
                        Navigator.popAndPushNamed(context, '/orders/choose-package');
                      },
                      child: Platform.isIOS
                          ? const Text('Continue')
                          : Text(
                              'Continue'.toUpperCase(),
                              style: Styles.androidButtonTextStyle,
                            )),
                  const SizedBox(
                    height: 30,
                  )
                ],
              )
          ],
        ),
      ),
    );
  }
}
