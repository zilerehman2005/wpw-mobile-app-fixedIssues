import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/Services/stripe_service.dart';
import 'package:wpw/globals.dart' as globals;
import 'package:wpw/utils.dart';

class Selector extends StatefulWidget {
  final String package;
  final String component;
  final dynamic selections;
  final int index;

  const Selector(
      {super.key,
      required this.package,
      this.selections,
      required this.component,
      required this.index});

  @override
  State<Selector> createState() => _SelectorState();
}

class _SelectorState extends State<Selector> {
  List<Color> colors = [];
  ApiService apiService = ApiService();
  dynamic selections;

  @override
  void initState() {
    super.initState();
    selections = widget.selections;
  }

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: selections.entries.map<Widget>((entry) {

logger.i('.......${"assets/images/${widget.component}/${Utils.formatString(entry.value['value'])}${entry.value['value'] != packageController.estimation['packs'][widget.package.toLowerCase()]['options'][widget.index]['value'] ? '-inactive' : ''}.svg"}');
          return GestureDetector(
            onTap: () async {
              EasyLoading.show();
              await packageController.updateEstimateData(widget.index,
                  widget.package.toLowerCase(), entry.value['value']);
              EasyLoading.dismiss();
            },
            child: Container(
              decoration: BoxDecoration(
                  border: Border.all(
                      color: entry.value['value'] ==
                              packageController.estimation['packs']
                                      [widget.package.toLowerCase()]['options']
                                  [widget.index]['value']
                          ? Colors.black
                          : Colors.transparent,
                      width: 1),
                  borderRadius: BorderRadius.circular(15)),
              height: 165,
              width: 115,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(5, 10, 5, 10),
                child: Column(
                  children: [
                    SvgPicture.asset(
                      'assets/images/${widget.component}/${Utils.formatString(entry.value['value'])}${entry.value['value'] != packageController.estimation['packs'][widget.package.toLowerCase()]['options'][widget.index]['value'] ? '-inactive' : ''}.svg',
                      width: 50,
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Text(
                      entry.value['value'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      '+ AED ${double.parse(entry.value['price'].toString()).toStringAsFixed(0)}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
