import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Views/Components/selector.dart' as component_select;
import 'package:wpw/styles.dart';
import 'package:wpw/globals.dart' as globals;
import 'package:wpw/utils.dart';

class Package extends StatefulWidget {
  final String packageName;
  final Color packageColor;
  final String packageDescription;
  final String packageUsageText;

  const Package({
    super.key,
    required this.packageName,
    required this.packageColor,
    required this.packageDescription,
    required this.packageUsageText,
  });

  @override
  State<Package> createState() => _PackageState();
}

class _PackageState extends State<Package> {
  bool showDetails = false;
  bool hasSelected = false;

  var priceFormatter = NumberFormat('#,##0.##', 'en_US');
  Styles styles = Styles();
  bool isLoading = false;

  bool isComponentEditable(
      PackageController packageController, String component) {
    if (packageController.wallRemainLight) {
      return component != 'number-of-colors' && component != 'paint-quality';
    } else {
      return component != 'number-of-colors' &&
          component != 'paint-quality' &&
          component != 'coats-of-paint';
    }
  }

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);
    return Container(
      decoration: BoxDecoration(
          color: showDetails ? widget.packageColor : Colors.white,
          border: Border.all(color: Colors.black, width: 1),
          borderRadius: const BorderRadius.all(Radius.circular(10))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          //Pack header
          GestureDetector(
            onTap: () {
              setState(() {
                showDetails = !showDetails;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                  color: widget.packageColor,
                  borderRadius: const BorderRadius.all(Radius.circular(10))),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(15, 5, 15, 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.packageName,
                      style: Platform.isIOS
                          ? const TextStyle(
                              fontSize: 24, fontFamily: 'SFProHeavy')
                          : const TextStyle(
                              fontSize: 24, fontFamily: 'PoppinsBold'),
                    ),
                    !showDetails
                        ? SvgPicture.asset(
                            'assets/images/arrow-down.svg',
                          )
                        : SvgPicture.asset(
                            'assets/images/arrow-up.svg',
                          )
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(
            height: 15,
          ),
          /**Pack Container**/
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      showDetails = !showDetails;
                    });
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'What is this package good for ?',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        widget.packageDescription,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const Divider(
                  color: Colors.black,
                ),
                /** Mini-bloc **/
                if (!showDetails)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          for (int counter = 0;
                              counter <
                                  packageController
                                      .estimation['packs']
                                          [widget.packageName.toLowerCase()]
                                          ['options']
                                      .length;
                              counter++)
                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/images/${packageController.estimation['packs'][widget.packageName.toLowerCase()]['options'][counter]['component']}/${Utils.formatString(packageController.estimation['packs'][widget.packageName.toLowerCase()]['options'][counter]['value'])}.svg',
                                  width: packageController
                                              .estimation['packs'][widget
                                                  .packageName
                                                  .toLowerCase()]['options']
                                              .length <=
                                          4
                                      ? 32
                                      : 15,
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                              ],
                            ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Text('Package Price',
                              style: TextStyle(fontSize: 12)),
                          Text(
                            'AED ${priceFormatter.format(packageController.estimation['packs'][widget.packageName.toLowerCase()]['total_price_ttc'])}',
                            style: Platform.isIOS
                                ? const TextStyle(
                                    fontFamily: 'SFProHeavy', fontSize: 24)
                                : const TextStyle(
                                    fontFamily: 'PoppinsBold', fontSize: 24),
                          )
                        ],
                      )
                    ],
                  ),
                const SizedBox(
                  height: 15,
                ),
                /** Details bloc **/
                if (showDetails)
                  Column(
                    children: [
                      for (int counter = 0;
                          counter <
                              packageController
                                  .estimation['packs']
                                      [widget.packageName.toLowerCase()]
                                      ['options']
                                  .length;
                          counter++)
                        Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      'assets/images/${packageController.estimation['packs'][widget.packageName.toLowerCase()]['options'][counter]['component']}/${Utils.formatString(packageController.estimation['packs'][widget.packageName.toLowerCase()]['options'][counter]['value'])}.svg',
                                      width: 50,
                                    ),
                                    const SizedBox(
                                      width: 15,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if (packageController
                                                            .estimation['packs']
                                                        [
                                                        widget
                                                            .packageName
                                                            .toLowerCase()]
                                                    ['options'][counter]
                                                ['edited'] ==
                                            true)
                                          const SizedBox(
                                            width: 41,
                                            height: 20,
                                            child: DecoratedBox(
                                                decoration: BoxDecoration(
                                                    color: Colors.black),
                                                child: Padding(
                                                  padding:
                                                      EdgeInsets.only(top: 4),
                                                  child: Text(
                                                    'EDITED',
                                                    style: TextStyle(
                                                        fontSize: 8,
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                    textAlign: TextAlign.center,
                                                  ),
                                                )),
                                          ),
                                        Text(packageController
                                                    .estimation['packs'][
                                                widget.packageName
                                                    .toLowerCase()]['options']
                                            [counter]['name']),
                                        Text(
                                          packageController.estimation['packs'][
                                                  widget.packageName
                                                      .toLowerCase()]['options']
                                              [counter]['value'],
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                                if (isComponentEditable(
                                    packageController,
                                    packageController.estimation['packs']
                                            [widget.packageName.toLowerCase()]
                                        ['options'][counter]['component']))
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        packageController.estimation['packs'][
                                                    widget.packageName.toLowerCase()]
                                                ['options'][counter]
                                            ['openDialog'] = !packageController
                                                    .estimation['packs']
                                                [widget.packageName.toLowerCase()]
                                            ['options'][counter]['openDialog'];
                                      });
                                    },
                                    child: Text(
                                      'Edit',
                                      style: Platform.isIOS
                                          ? const TextStyle(
                                              fontFamily: 'SFProSemi',
                                              fontSize: 15)
                                          : const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15),
                                    ),
                                  ),
                                //TODO: For now its the palette chooser replace with API data if simple selection or palette chooser
                                if (packageController.estimation['packs']
                                            [widget.packageName.toLowerCase()]
                                        ['options'][counter]['component'] ==
                                    'number-of-colors')
                                  Row(

                                    children: [
                                      Container(
                                        alignment: Alignment.centerRight,

                                        width: 70,
                                        height: 40,
                                        child: Stack(
                                          clipBehavior: Clip.none,
                                          children: List.generate(
                                            widget.packageName.toLowerCase() ==
                                                    'entry'
                                                ? packageController
                                                    .entryColors.length
                                                : widget.packageName
                                                            .toLowerCase() ==
                                                        'intermediate'
                                                    ? packageController
                                                        .intermediateColors
                                                        .length
                                                    : widget.packageName
                                                                .toLowerCase() ==
                                                            'advanced'
                                                        ? packageController
                                                            .advancedColors
                                                            .length
                                                        : 0,
                                            (index) {
                                              return Positioned(
                                                top: 5,

                                                left: index *
                                                    20, // Adjust overlap (lower value = more overlap)
                                                child: Container(
                                                  width: 30,
                                                  height: 30,

                                                  decoration: BoxDecoration(
                                                    color: widget.packageName
                                                                .toLowerCase() ==
                                                            'entry'
                                                        ? packageController
                                                            .entryColors[index]!
                                                            .values
                                                            .first
                                                        : widget.packageName
                                                                    .toLowerCase() ==
                                                                'intermediate'
                                                            ? packageController
                                                                .intermediateColors[
                                                                    index]!
                                                                .values
                                                                .first
                                                            : widget.packageName
                                                                        .toLowerCase() ==
                                                                    'advanced'
                                                                ? packageController
                                                                    .advancedColors[
                                                                        index]!
                                                                    .values
                                                                    .first
                                                                : Colors.red,
                                                    border: Border.all(
                                                        color: Colors.black),
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ),

                                      Container(

                                        child: GestureDetector(
                                          onTap: () async {
                                            packageController.setChoosedPackage(
                                                widget.packageName.toLowerCase());
                                            packageController.setColors(
                                                widget.packageName.toLowerCase(),
                                                packageController.estimation[
                                                                'packs'][
                                                            widget.packageName
                                                                .toLowerCase()]
                                                        ['options'][counter]
                                                    ['value']);

                                            await Navigator.pushNamed(context,
                                                '/orders/number-of-colors',
                                                arguments: {
                                                  'selections': packageController
                                                                      .estimation[
                                                                  'packs'][
                                                              widget.packageName
                                                                  .toLowerCase()]
                                                          ['options'][counter]
                                                      ['price_others'],
                                                  'index': counter,
                                                  'packageName': widget
                                                      .packageName
                                                      .toLowerCase()
                                                });
                                          },
                                          child: Text('Add',
                                              style: Platform.isIOS
                                                  ? const TextStyle(
                                                      fontFamily: 'SFProSemi',
                                                      fontSize: 15)
                                                  : const TextStyle(
                                                      fontFamily: 'PoppinsBold',
                                                      fontSize: 15)),
                                        ),
                                      )
                                    ],
                                  )
                              ],
                            ),
                            Column(
                              children: [
                                const SizedBox(
                                  height: 15,
                                ),
                                if (packageController.estimation['packs']
                                            [widget.packageName.toLowerCase()]
                                        ['options'][counter]['openDialog'] ==
                                    true)
                                  component_select.Selector(
                                    package: widget.packageName,
                                    selections: packageController
                                                .estimation['packs']
                                            [widget.packageName.toLowerCase()]
                                        ['options'][counter]['price_others'],
                                    component: packageController
                                                .estimation['packs']
                                            [widget.packageName.toLowerCase()]
                                        ['options'][counter]['component'],
                                    index: counter,
                                  ),
                              ],
                            ),
                            const Divider(
                              color: Colors.black,
                              height: 25,
                            ),
                          ],
                        ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Package Price',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'AED ${priceFormatter.format(packageController.estimation['packs'][widget.packageName.toLowerCase()]['total_price_ttc'])}',
                            style: Platform.isIOS
                                ? const TextStyle(
                                    fontFamily: 'SFProHeavy', fontSize: 24)
                                : const TextStyle(
                                    fontFamily: 'PoppinsBold', fontSize: 24),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 35,
                      ),
                      Text(widget.packageUsageText),
                      const SizedBox(
                        height: 35,
                      ),
                      ElevatedButton(
                          onPressed: () async {
                            Color? selectedColor;

                            final pkg = widget.packageName.toLowerCase();
                            if (pkg == 'entry' &&
                                packageController.entryColors.isNotEmpty) {
                              selectedColor = packageController
                                  .entryColors[0]?.values.first;
                            } else if (pkg == 'intermediate' &&
                                packageController
                                    .intermediateColors.isNotEmpty) {
                              selectedColor = packageController
                                  .intermediateColors[0]?.values.first;
                            } else if (pkg == 'advanced' &&
                                packageController.advancedColors.isNotEmpty) {
                              selectedColor = packageController
                                  .advancedColors[0]?.values.first;
                            }

                            // First click: Set selected flag
                            if (!hasSelected) {


                              if (selectedColor == null ||
                                  selectedColor == Colors.white) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      backgroundColor: Colors.red,
                                      content: Text(
                                          'Please select a color before proceeding')),
                                );
                                return;
                              }

                              setState(() {
                                hasSelected = true;
                              });
                              return;
                            }

                            packageController.setChoosedPackage(pkg);

                            Navigator.pushNamed(
                                context, '/orders/personal-informations');
                          },
                          style: Styles.iOSButtonStyle,
                          child: !isLoading
                              ? Platform.isIOS
                                  ? Text(hasSelected ? 'Continue' : 'Select')
                                  : Text(
                                      hasSelected
                                          ? 'Continue'.toUpperCase()
                                          : 'Select'.toUpperCase(),
                                      style: Styles.androidButtonTextStyle,
                                    )
                              : const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(),
                                )),
                      const SizedBox(
                        height: 15,
                      )
                    ],
                  )
              ],
            ),
          )
        ],
      ),
    );
  }
}
