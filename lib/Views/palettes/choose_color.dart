import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Views/palettes/manual_chooser.dart';
import 'package:wpw/Views/palettes/palette_chooser.dart';
import 'package:wpw/styles.dart';

class ChooseColor extends StatefulWidget {
  const ChooseColor({super.key});

  @override
  State<ChooseColor> createState() => _ChooseColorState();
}

class _ChooseColorState extends State<ChooseColor> {
  int status = 0;
  int index = 0;
  String type = 'update';
  Color? selectedColor;
  int colorToPick = 1;

  void setColor(value) {
    setState(() {
      selectedColor = value;
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

    if (args['packageName'] == 'entry') {
      colorToPick = packageController.entryColors.length;
    }
    if (args['packageName'] == 'intermediate') {
      colorToPick = packageController.intermediateColors.length;
    }
    if (args['packageName'] == 'advanced') {
      colorToPick = packageController.advancedColors.length;
    }

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return;
          Navigator.pop(context, selectedColor);
        },
        child: SafeArea(
            child: Scaffold(
          appBar: AppBar(
              centerTitle: true,
              title: Platform.isIOS
                  ? const Text('Choose Your Color')
                  : const Text(
                      'Choose Your Color',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
              actions: [
                Builder(
                  builder: (context) => IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.close),
                  ),
                )
              ]),
          body: status == 0
                  ? PaletteChooser(
                      packageName: args['packageName'] == 'entry'
                          ? 'entry'
                          : args['packageName'] == 'intermediate'
                              ? 'mid'
                              : args['packageName'] == 'advanced'
                                  ? 'premium'
                                  : '',
                      colorToPick: colorToPick,
                    )

                      : null,
        )));
  }
}
