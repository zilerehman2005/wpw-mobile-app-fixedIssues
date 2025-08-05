import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/styles.dart';
import 'package:wpw/utils.dart';

class NumberOfColors extends StatefulWidget {
  const NumberOfColors({super.key});

  @override
  State<NumberOfColors> createState() => _NumberOfColorsState();
}

class _NumberOfColorsState extends State<NumberOfColors>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _borderColorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);

    _borderColorAnimation = ColorTween(
      begin: const Color.fromARGB(255, 255, 255, 255),
      end: const Color.fromARGB(255, 169, 166, 0),
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildAddButton(VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black12),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Platform.isIOS
              ? const Text('Choose Your Color')
              : const Text('Choose Your Color',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          actions: [
            Builder(
              builder: (context) => IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            )
          ],
        ),
        body: Stack(
          children: [
            Positioned(
              bottom: MediaQuery.of(context).size.shortestSide > 600 ? 75 : 0,
              left: 0,
              right: 0,
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                height:
                    MediaQuery.of(context).size.shortestSide > 600 ? 415 : 215,
                child: SvgPicture.asset(
                  'assets/images/bg-bottom-yellow.svg',
                  fit: BoxFit.fill,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 15),
                  const Text('Amount of colors', textAlign: TextAlign.center),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: args['selections'].entries.map<Widget>((entry) {
                      return GestureDetector(
                        onTap: () async {
                          EasyLoading.show();
                          await packageController.updateEstimateData(
                              args['index'],
                              args['packageName'],
                              entry.value['value']);
                          EasyLoading.dismiss();
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: entry.value['value'] ==
                                      packageController.estimation['packs']
                                              [args['packageName']]['options']
                                          [args['index']]['value']
                                  ? Colors.black
                                  : Colors.transparent,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          height: 155,
                          width: 115,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(5, 10, 5, 10),
                            child: Column(
                              children: [
                                SvgPicture.asset(
                                  'assets/images/number-of-colors/${Utils.formatString(entry.value['value'])}${entry.value['value'] != packageController.estimation['packs'][args['packageName']]['options'][args['index']]['value'] ? '-inactive' : ''}.svg',
                                  width: 50,
                                ),
                                const SizedBox(height: 15),
                                Text(entry.value['value'],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                    textAlign: TextAlign.center),
                                Text(
                                  '+ AED ${entry.value['price'].toInt()} per ${packageController.measure}',
                                  style: const TextStyle(fontSize: 12),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 30),
                  const Divider(color: Colors.black),
                  const SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Consumer<PackageController>(
                        builder: (context, packageController, child) {
                          List<Map<String, Color>> colors =
                              args['packageName'] == 'entry'
                                  ? packageController.entryColors
                                  : args['packageName'] == 'intermediate'
                                      ? packageController.intermediateColors
                                      : args['packageName'] == 'advanced'
                                          ? packageController.advancedColors
                                          : [];

                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: colors.asMap().entries.map((entry) {
                              int index = entry.key;
                              Color color = entry.value.values.first;

                              return GestureDetector(
                                onTap: () {
                                  if (index > 1) {
                                    packageController.removeColor(
                                        args['packageName'], index);
                                  }
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: color,
                                      border: Border.all(
                                          color: Colors.black, width: 2),
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    child: index > 1
                                        ? const Icon(Icons.remove)
                                        : null,
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                      if (args['packageName'] == 'entry' &&
                          packageController.entryColors.length <
                              packageController.colorToTake)
                        _buildAddButton(() => packageController
                            .setColorNumber(args['packageName'])),
                      if (args['packageName'] == 'intermediate' &&
                          packageController.intermediateColors.length <
                              packageController.colorToTake)
                        _buildAddButton(() => packageController
                            .setColorNumber(args['packageName'])),
                      if (args['packageName'] == 'advanced' &&
                          packageController.advancedColors.length <
                              packageController.colorToTake)
                        _buildAddButton(() => packageController
                            .setColorNumber(args['packageName'])),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (packageController.colorToTake > 2)
                    const Text('up to 4 colors', textAlign: TextAlign.center),
                  const SizedBox(height: 25),
                  AnimatedBuilder(
                    animation: _borderColorAnimation,
                    builder: (context, child) {
                      return Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _borderColorAnimation.value!,
                            width: 2.5,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ElevatedButton(
                          onPressed: () async {
                            EasyLoading.show();
                            await packageController.getColorPalette();
                            await packageController.getRecommendedOptions(
                                args['packageName'] == 'entry'
                                    ? packageController.entryColors.length
                                    : args['packageName'] == 'intermediate'
                                        ? packageController
                                            .intermediateColors.length
                                        : args['packageName'] == 'advanced'
                                            ? packageController
                                                .advancedColors.length
                                            : 1);
                            if (packageController.colorPalette != null &&
                                packageController.recommendedColors != null) {
                              EasyLoading.dismiss();
                              print(args['packageName']);
                              Navigator.pushNamed(context, '/orders/palette',
                                  arguments: {
                                    'packageName': args['packageName']
                                  });
                            } else {
                              EasyLoading.dismiss();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  backgroundColor: Colors.red,
                                  content: Text(
                                    'Failed to get color palette, please try again later',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              );
                            }
                          },
                          style: Styles.iOSButtonStyle,
                          child: Text(
                            Platform.isIOS ? 'Choose colors' : 'CHOOSE COLORS',
                            style: Platform.isIOS
                                ? null
                                : Styles.androidButtonTextStyle,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 225),
                  const Text(
                    'Disclaimer: Colors might differ in real life',
                    textAlign: TextAlign.center,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
