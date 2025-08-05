import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/styles.dart';
import 'package:wpw/globals.dart' as globals;

class ManualChooser extends StatefulWidget {
  final int colorToPick;
  final String packageName;

  const ManualChooser({super.key, required this.colorToPick, required this.packageName});

  @override
  State<ManualChooser> createState() => _ManualChooserState();
}

class _ManualChooserState extends State<ManualChooser> {
  List<Map<String, String>> colors = [];
  Styles styles = Styles();
  List<TextEditingController> controllers = [];

  // Validate if the color is a valid hex code
  bool isValidHexColor(String hex) {
    final hexColorRegExp = RegExp(r'^#?([0-9A-Fa-f]{6})$');
    return hexColorRegExp.hasMatch(hex);
  }

  // Check if all color codes in the list are valid
  bool areAllColorsValid() {
    // Ensure no empty strings and all are valid hex codes
    return colors.isNotEmpty && colors.every((color) => isValidHexColor(color['hex']!));
  }

  @override
  void initState() {
    super.initState();
    colors = List.generate(widget.colorToPick, (index) => {'name': '', 'hex': ''});
    for (int i = 0; i < widget.colorToPick; i++) {
      controllers.add(TextEditingController());
    }
  }

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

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
                height: 40,
              ),
              const Text(
                'Enter the color code',
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: 30,
              ),
              const Divider(
                thickness: 1,
                color: Colors.black,
              ),
              const SizedBox(
                height: 30,
              ),
              for (int x = 0; x < widget.colorToPick; x++)
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: TypeAheadField<Map<String, dynamic>>(
                            controller: controllers[x],
                            suggestionsCallback: (search) => packageController.getColorSuggestions(search),
                            builder: (context, controller, focusNode) {
                              return TextField(
                                controller: controllers[x],
                                focusNode: focusNode,
                                autofocus: true,
                                decoration: Platform.isIOS ? Styles.inputBasicsIos : Styles.inputBasicsAndroid,
                                onChanged: (value) {
                                  controllers[x].text = value;
                                },
                              );
                            },
                            itemBuilder: (context, color) {
                              return ListTile(
                                title: Text(color['name']),
                              );
                            },
                            onSelected: (data) {
                              controllers[x].text = data['name'];
                              setState(() {
                                colors[x]['name'] = data['name'];
                                colors[x]['hex'] = data['hex'];
                              });
                              print(controllers[x].text);
                            },
                            emptyBuilder: (context) => const Text(''),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                            child: Container(
                          width: 175,
                          height: 125,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 1),
                            borderRadius: BorderRadius.circular(15),
                            color: colors.isNotEmpty ? styles.hexToColor(colors[x]['hex']) : Colors.white,
                          ),
                        )),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    )
                  ],
                ),
              const SizedBox(
                height: 30,
              ),
              const Divider(
                thickness: 1,
                color: Colors.black,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: !areAllColorsValid() ? const Color(0xffe5e5e5) : Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.fromLTRB(0, 20, 0, 20),
                      minimumSize: const Size(double.infinity, 50),
                      elevation: 0),
                  onPressed: () {
                    if (areAllColorsValid()) {
                      packageController.replaceColors(widget.packageName, colors, 2);
                      Navigator.popAndPushNamed(context, '/orders/choose-package');
                    }
                  },
                  child: const Text('Continue'))
            ],
          ),
        ));
  }
}
