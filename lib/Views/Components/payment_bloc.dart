import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:logger/logger.dart';
import 'package:wpw/Controllers/order_controller.dart';
import 'package:wpw/Models/Payments.dart';

class PaymentBloc extends StatefulWidget {
  final Payments payments;

  const PaymentBloc({super.key, required this.payments});

  @override
  State<PaymentBloc> createState() => _OrderBlocState();
}

class _OrderBlocState extends State<PaymentBloc> {
  bool showSharebox = false;
  var priceFormatter = NumberFormat('#,##0.##', 'en_US');
  OrderController orderController = OrderController();

  // Form controllers
  final TextEditingController projectDescription = TextEditingController();
  final ExpansionTileController _controller = ExpansionTileController();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    projectDescription.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    projectDescription.dispose();
    super.dispose();
  }

  void toggleExpansion() {
    print('message, ${widget.payments}');
    Logger().i('message, ${widget.payments}');
    //   print('hiiiiii');
    //   _controller.collapse();
    // } else {
    //   _controller.expand();
    // }
  }

  @override
  Widget build(BuildContext context) {
    final isIos = Platform.isIOS;
    return Padding(
      padding:
          isIos ? EdgeInsets.zero : const EdgeInsets.fromLTRB(15, 0, 15, 0),
      child: Column(
        children: [
          GestureDetector(
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: isIos
                        ? const Color.fromARGB(255, 255, 255, 255)
                        : const Color(0xffD9D9D9),
                    borderRadius:
                        isIos ? BorderRadius.zero : BorderRadius.circular(10),
                    border: Border(
                      bottom: isIos
                          ? const BorderSide(width: 1, color: Colors.grey)
                          : BorderSide.none,
                    ),
                  ),
                  padding: isIos
                      ? const EdgeInsets.fromLTRB(0, 5, 0, 5)
                      : const EdgeInsets.fromLTRB(10, 5, 10, 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Service',
                            style: TextStyle(
                              fontSize: isIos ? 16 : 12,
                              fontFamily: isIos ? 'SfPro' : 'Poppines',
                            ),
                          ),
                          Text(
                            '${widget.payments.service} Painting',
                            style: TextStyle(
                                fontFamily:
                                    isIos ? 'SfProHeavy' : 'PoppinsBold',
                                fontSize: isIos ? 16 : 14),
                          )
                        ],
                      ),
                      GestureDetector(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              'Invoice No.',
                              style: TextStyle(
                                fontSize: 12,
                                fontFamily: 'Poppines',
                              ),
                            ),
                            Text(widget.payments.invoiceNumber,
                                style: TextStyle(
                                    fontSize: 14,
                                    fontFamily:
                                        isIos ? 'SfProHeavy' : 'PoppinsBold')),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: isIos
                      ? const EdgeInsets.fromLTRB(0, 0, 0, 10)
                      : const EdgeInsets.fromLTRB(20, 10, 20, 10),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 15,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Reference number',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: isIos ? 'SfPro' : 'Poppins',
                                  )),
                              Text(
                                "#${widget.payments.referenceNumber}",
                                style: TextStyle(
                                    fontSize: 14,
                                    fontFamily:
                                        isIos ? 'SfProHeavy' : 'PoppinsBold'),
                              )
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'Payment date',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: isIos ? 'SfPro' : 'Poppins'),
                              ),
                              Text(
                                widget.payments.paymentDate,
                                style: TextStyle(
                                    fontFamily:
                                        isIos ? 'SfProHeavy' : 'PoppinsBold',
                                    fontSize: 14),
                              )
                            ],
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Payment method',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: isIos ? 'SfPro' : 'Poppins'),
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.credit_card_rounded),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const Text('••••'),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    widget.payments.paymentMethod.last4 ?? '',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: isIos
                                            ? 'SfProHeavy'
                                            : 'PoppinsBold'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'Price',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontFamily: isIos ? 'SfPro' : 'Poppins'),
                              ),
                              Text(
                                'AED ${priceFormatter.format(widget.payments.price)}',
                                style: TextStyle(
                                    fontFamily:
                                        isIos ? 'SfProHeavy' : 'PoppinsBold',
                                    fontSize: 14),
                              )
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          )
        ],
      ),
    );
  }
}
// }

extension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${this.substring(1)}";
  }
}
