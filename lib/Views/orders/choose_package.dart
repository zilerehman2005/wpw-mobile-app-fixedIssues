import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Views/Components/faq_expandable.dart';
import 'package:wpw/Views/Components/package.dart';
import 'package:wpw/Views/Components/step_progress_indicator.dart';
import 'package:wpw/styles.dart';
import 'package:wpw/globals.dart' as globals;

class ChoosePackage extends StatefulWidget {
  const ChoosePackage({super.key});

  @override
  State<ChoosePackage> createState() => _ChoosePackageState();
}

class _ChoosePackageState extends State<ChoosePackage> {
  bool hasSelected = false;
  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);

    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
          centerTitle: true,
          title: Platform.isIOS
              ? const Text('Select Package')
              : const Text(
                  'Select Package',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
          actions: [
            Builder(
              builder: (context) => IconButton(
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                },
                icon: const Icon(Icons.info_outline),
              ),
            )
          ]),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              if (Platform.isIOS)
                LinearProgressIndicator(
                  value: 0.3,
                  backgroundColor: const Color(0xffE5E5E5),
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(15),
                ),
              if (Platform.isAndroid)
                const StepProgressIndicator(
                  strokeWidth: 2,
                  currentStep: 2,
                ),
              const SizedBox(
                height: 30,
              ),
              Package(
                packageName: 'Entry',
                packageColor: Styles.entryColor,
                packageDescription:
                    'Ideal for situations where functionality and cost-efficiency are prioritized, common for rental properties and quick touch-ups.',
                packageUsageText:
                    "You've selected <entry> package, if you make adjustments to number of colors, wall state and number of coats, it will affect the price of this package.",
              ),
              const SizedBox(
                height: 20,
              ),
              Package(
                packageName: 'Intermediate',
                packageColor: Styles.intermediateColor,
                packageDescription:
                    'Balanced choice for everyday living, where durability and a good finish matter, perfect for family homes or projects where walls see moderate use.',
                packageUsageText:
                    "You've selected <intermediate> package, if you make adjustments to number of colors, wall state and number of coats, it will affect the price of this package.",
              ),
              const SizedBox(
                height: 20,
              ),
              Package(
                packageName: 'Advanced',
                packageColor: Styles.advancedColor,
                packageDescription:
                    'High-quality finish for long-lasting durability and a stunning visual appearance, chosen for luxury homes, or spaces requiring a professional look.',
                packageUsageText:
                    "You've selected <advanced> package, if you make adjustments to number of colors, wall state and number of coats, it will affect the price of this package.",
              ),
              SizedBox(height: 20,),
            // Platform.isAndroid?
            //   ElevatedButton(
            //       onPressed: () async {
            //         Color? selectedColor;
            //
            //         final pkg = packageController.choosedPackage.toLowerCase();
            //         if (pkg == 'entry' &&
            //             packageController.entryColors.isNotEmpty) {
            //           selectedColor = packageController
            //               .entryColors[0]?.values.first;
            //         } else if (pkg == 'intermediate' &&
            //             packageController
            //                 .intermediateColors.isNotEmpty) {
            //           selectedColor = packageController
            //               .intermediateColors[0]?.values.first;
            //         } else if (pkg == 'advanced' &&
            //             packageController.advancedColors.isNotEmpty) {
            //           selectedColor = packageController
            //               .advancedColors[0]?.values.first;
            //         }
            //
            //         // First click: Set selected flag
            //         if (!hasSelected) {
            //
            //
            //           if (selectedColor == null ||
            //               selectedColor == Colors.white) {
            //             ScaffoldMessenger.of(context).showSnackBar(
            //               const SnackBar(
            //                   backgroundColor: Colors.red,
            //                   content: Text(
            //                       'Please select a color before proceeding')),
            //             );
            //             return;
            //           }
            //
            //           setState(() {
            //             hasSelected = true;
            //           });
            //           return;
            //         }
            //
            //         packageController.setChoosedPackage(pkg);
            //
            //         Navigator.pushNamed(
            //             context, '/orders/personal-informations');
            //       },
            //     style: Styles.iOSButtonStyle,
            //     child:Text(
            //       Platform.isIOS
            //           ? 'Next'
            //           : 'Next Step'.toUpperCase(),
            //       style: Platform.isAndroid
            //           ? Styles.androidButtonTextStyle
            //           : null,
            //     )
            //
            //   ):SizedBox(),
            //   const SizedBox(
            //     height: 30,
            //   )
            ],
          ),
        ),
      ),
      endDrawer: const FaqExpandable(),
    ));
  }
}
