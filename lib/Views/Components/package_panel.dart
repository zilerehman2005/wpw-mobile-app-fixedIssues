import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/globals.dart' as globals;
import 'package:wpw/utils.dart';

class PackagePanel extends StatelessWidget {
  const PackagePanel({super.key});

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: Platform.isAndroid ? 20 : 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                width: Platform.isAndroid ? 40 : 150,
                height: 5,
                decoration: BoxDecoration(
                    color: Platform.isAndroid ? Colors.white : Colors.black,
                    borderRadius: const BorderRadius.all(Radius.circular(12.0))),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            '${Utils.capitalize(packageController.choosedPackage)} Package',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(
            height: 36,
          ),
          for (int counter = 0;
              counter < packageController.estimation['packs'][packageController.choosedPackage]['options'].length;
              counter++)
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          packageController.estimation['packs'][packageController.choosedPackage]['options'][counter]
                              ['name'],
                          style: const TextStyle(fontSize: 12),
                        ),
                        Text(
                            packageController.estimation['packs'][packageController.choosedPackage]['options'][counter]
                                ['value'],
                            style: const TextStyle(fontWeight: FontWeight.bold))
                      ],
                    ),
                    Text(
                      '+ AED ${globals.priceFormatter.format(packageController.estimation['packs'][packageController.choosedPackage]['options'][counter]['price'])}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Package Price',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                'AED ${globals.priceFormatter.format(packageController.estimation['packs'][packageController.choosedPackage]['total_price_ttc'])}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              )
            ],
          )
        ],
      ),
    );
  }
}
