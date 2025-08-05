import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/order_controller.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/Controllers/stripe_controller.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/Services/preference_service.dart';
import 'package:wpw/Views/Components/faq_expandable.dart';
import 'package:wpw/Views/Components/step_progress_indicator.dart';
import 'package:wpw/styles.dart';
import 'package:wpw/globals.dart' as globals;

class PriceBreakdown extends StatefulWidget {
  const PriceBreakdown({super.key});

  @override
  State<PriceBreakdown> createState() => _PriceBreakdownState();
}

class _PriceBreakdownState extends State<PriceBreakdown> {
  Styles styles = Styles();
  var priceFormatter = NumberFormat('#,##0.##', 'en_US');
  String colors = '';
  StripeController stripeController = StripeController();
  ApiService apiService = ApiService();
  bool isLoading = false;
  OrderController orderController = OrderController();
  PreferenceService preferenceService = PreferenceService();
  String _selectedPayment = 'payment'; // Initial group value
  Future<void> initPaymentSheet(dynamic data) async {
    try {
      if (Platform.isIOS) {
        await Stripe.instance.initPaymentSheet(
          paymentSheetParameters: SetupPaymentSheetParameters(
            customFlow: false,
            merchantDisplayName: 'We Paint Well',
            paymentIntentClientSecret: data['paymentIntent'],
            customerId: data['customer'],
            customerEphemeralKeySecret: data['ephemeralKey'],
            applePay: const PaymentSheetApplePay(
              merchantCountryCode: 'AE',
            ),
            style: MediaQuery.of(context).platformBrightness == Brightness.dark
                ? ThemeMode.dark
                : ThemeMode.light,
          ),
        );
      } else {
        await Stripe.instance.initPaymentSheet(
          paymentSheetParameters: SetupPaymentSheetParameters(
            customFlow: false,
            merchantDisplayName: 'We Paint Well',
            paymentIntentClientSecret: data['paymentIntent'],
            customerId: data['customer'],
            customerEphemeralKeySecret: data['ephemeralKey'],
            googlePay: const PaymentSheetGooglePay(
              merchantCountryCode: 'AE',
              testEnv: true,
            ),
            style: MediaQuery.of(context).platformBrightness == Brightness.dark
                ? ThemeMode.dark
                : ThemeMode.light,
          ),
        );
      }
      await Stripe.instance.presentPaymentSheet();
      await apiService.updateOrder(
          globals.orderId, jsonEncode({'status': 'new'}));

      setState(() {
        isLoading = false;
      });
      await orderController.cleanupOrderPreference();
      Navigator.pushReplacementNamed(context, '/orders/payment-confirmation');
    } on StripeException catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              'Payment cancelled',
              textAlign: TextAlign.center,
            )),
      );
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              "Something went wrong, please try again later",
              textAlign: TextAlign.center,
            )),
      );
      rethrow;
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);

    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
                centerTitle: true,
                title: Platform.isIOS
                    ? const Text('Price Breakdown')
                    : const Text(
                        'Price Breakdown',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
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
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (Platform.isAndroid)
                      const StepProgressIndicator(
                        strokeWidth: 2,
                        currentStep: 5,
                      ),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      '${toBeginningOfSentenceCase(packageController.choosedPackage.toString())} Package',
                      style: Platform.isIOS
                          ? const TextStyle(
                              fontSize: 24, fontFamily: 'SFProHeavy')
                          : const TextStyle(
                              fontSize: 24, fontFamily: 'PoppinsBold'),
                      textAlign: TextAlign.center,
                    ),
                    const Divider(
                      color: Color(0xffE5E5E5),
                      thickness: 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Base price'),
                            Text(
                              'Base cost for service: ${packageController.service.name}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            )
                          ],
                        ),
                        Text(
                          'AED ${priceFormatter.format(packageController.estimation['base_price'])}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                    const Divider(
                      color: Color(0xffE5E5E5),
                      thickness: 1,
                    ),
                    for (int counter = 0;
                        counter <
                            packageController
                                .estimation['packs']
                                    [packageController.choosedPackage]
                                    ['options']
                                .length;
                        counter++)
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(packageController.estimation['packs']
                                          [packageController.choosedPackage]
                                      ['options'][counter]['name']),
                                  Text(
                                    packageController.estimation['packs']
                                            [packageController.choosedPackage]
                                        ['options'][counter]['value'],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  )
                                ],
                              ),
                              Text(
                                '+ AED ${priceFormatter.format(packageController.estimation['packs'][packageController.choosedPackage]['options'][counter]['price'])}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              )
                            ],
                          ),
                          if (packageController.estimation['packs']
                                      [packageController.choosedPackage]
                                  ['options'][counter]['component'] ==
                              'number-of-colors')
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 10,
                                ),
                                const Text(
                                  'Selected colors',
                                  textAlign: TextAlign.start,
                                ),
                                if (packageController.choosedPackage == 'entry')
                                  Text(
                                      packageController.entryColors
                                          .map(
                                              (colorMap) => colorMap.keys.first)
                                          .join(", "),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                if (packageController.choosedPackage ==
                                    'intermediate')
                                  Text(
                                      packageController.intermediateColors
                                          .map(
                                              (colorMap) => colorMap.keys.first)
                                          .join(", "),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                if (packageController.choosedPackage ==
                                    'advanced')
                                  Text(
                                      packageController.advancedColors
                                          .map(
                                              (colorMap) => colorMap.keys.first)
                                          .join(", "),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold))
                              ],
                            ),
                          const Divider(
                            color: Color(0xffE5E5E5),
                            thickness: 1,
                          )
                        ],
                      ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Subtotal',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          '+ AED ${globals.priceFormatter.format(packageController.estimation['packs'][packageController.choosedPackage]['total_price_ht'])}',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        )
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'VAT 5%',
                        ),
                        Text(
                          '+ AED ${priceFormatter.format(packageController.estimation['packs'][packageController.choosedPackage]['tva'])}',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Price',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 20),
                        ),
                        Text(
                          '+ AED ${priceFormatter.format(packageController.estimation['packs'][packageController.choosedPackage]['total_price_ttc'])}',
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 20),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xffF0959A)),
                          borderRadius: BorderRadius.circular(15),
                          color: const Color(0xa6F0959A)),
                      child: const Padding(
                        padding: EdgeInsets.all(15),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.info_outline),
                            SizedBox(
                              width: 5,
                            ),
                            Expanded(
                                child: Text(
                                    'The price is based on the information you provided. If the actual size of your home, wall conditions, or other parameters of the project differ, the final price may be adjusted accordingly.'))
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'HOW TO PAY?',
                          style: Platform.isIOS
                              ? const TextStyle(
                                  fontSize: 24, fontFamily: 'SFProHeavy')
                              : const TextStyle(
                                  fontSize: 24, fontFamily: 'PoppinsBold'),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 10),

                        Row(

                          children: [
                            Radio(

                              value: 'full',
                              groupValue: _selectedPayment,
                              onChanged: (value) {
                                setState(() {
                                  _selectedPayment = value.toString();
                                });
                                print('Selected: Installment');
                              },
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    'Pay in full',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  Text(
                                      'Completion: AED ${priceFormatter.format(packageController.estimation['packs'][packageController.choosedPackage]['total_price_ttc'])}'),
                                ],
                              ),
                            )
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Radio(
                              value: 'installment',
                              groupValue: _selectedPayment,
                              onChanged: (value) {
                                setState(() {
                                  _selectedPayment = value.toString();
                                });
                                print('Selected: Installment');
                              },
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 1.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(height: 10,),
                                  const Text(
                                    'Pay 50% now, and 50% on job completion',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15),
                                  ),
                                  Text(
                                      'Deposit: AED ${priceFormatter.format(packageController.estimation['packs'][packageController.choosedPackage]['total_price_ttc']/2)}'),
                                  Text(
                                      'Completion: AED ${priceFormatter.format(packageController.estimation['packs'][packageController.choosedPackage]['total_price_ttc']/2)}'),],
                              ),
                            )
                          ],
                        ),

                        // RadioListTile(
                        //   title: Text('Pay 50% now, and 50% on job completion'),
                        //
                        //   subtitle: Column(
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //
                        //     children: [
                        //       Text('Deposit: AED ${priceFormatter.format(packageController.estimation['packs'][packageController.choosedPackage]['total_price_ttc']/2)}'),
                        //       Text('Completion: AED ${priceFormatter.format(packageController.estimation['packs'][packageController.choosedPackage]['total_price_ttc']/2)}'),
                        //     ],
                        //   ),
                        //   value: 'installment',
                        //   groupValue: _selectedPayment,
                        //   onChanged: (value) {
                        //     setState(() {
                        //       _selectedPayment = value.toString();
                        //     });
                        //     print('Selected: Installment');
                        //   },
                        // ),
                        SizedBox(height: 20),
                      ],
                    ),
                    ElevatedButton(
                        style: Styles.iOSButtonStyle,
                        onPressed: !isLoading
                            ? () async {
                                setState(() {
                                  isLoading = true;
                                });
                                Map<String, dynamic> stripeData =
                                    await stripeController.initPayment(
                                        packageController.name,
                                        packageController.estimation['packs'][
                                                packageController
                                                    .choosedPackage]
                                            ['total_price_ttc']);
                                await packageController
                                    .createOrder(stripeData['paymentIntentId']);
                                initPaymentSheet(stripeData);
                              }
                            : null,
                        child: !isLoading
                            ? Text(
                                Platform.isIOS
                                    ? 'Go To Payment'
                                    : 'Go To Payment'.toUpperCase(),
                                style: Platform.isAndroid
                                    ? Styles.androidButtonTextStyle
                                    : null,
                              )
                            : const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(),
                              )),
                    const SizedBox(
                      height: 20,
                    )
                  ],
                ),
              ),
            ),
            endDrawer: const FaqExpandable()));
  }
}
