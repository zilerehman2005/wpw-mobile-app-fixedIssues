import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:provider/provider.dart';
import 'package:wpw/Controllers/order_controller.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/styles.dart';

class InquiryBloc extends StatefulWidget {
  final String reference;
  final String serviceName;
  final dynamic price;
  final String status;
  final int orderId;
  final String trackNumber;
  final String created_at;

  const InquiryBloc({
    super.key,
    required this.reference,
    required this.serviceName,
    required this.price,
    required this.status,
    required this.orderId,
    required this.trackNumber,
    required this.created_at,
  });

  @override
  State<InquiryBloc> createState() => _OrderBlocState();
}

class _OrderBlocState extends State<InquiryBloc> {
  bool showSharebox = false;
  var priceFormatter = NumberFormat('#,##0.##', 'en_US');
  OrderController orderController = OrderController();

  @override
  void initState() {
    super.initState();
    // Prefill project description from PackageController if available
    final packageController =
        Provider.of<PackageController>(context, listen: false);
    // projectDescription.text = packageController.projectDescription ?? '';
  }

  String formatDate(String inputDate) {
    try {
      final dateTime = DateTime.parse(inputDate);
      return DateFormat('dd/MM/yyyy').format(dateTime);
    } catch (e) {
      return inputDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);

    if (Platform.isIOS) {
      return Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/order-tracking', arguments: {
                'trackNumber': widget.trackNumber,
                'service': widget.serviceName,
                'reference': widget.reference,
                'createdAt': widget.created_at,
                'orderId': widget.orderId,
              });
            },
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Order No.',
                      style: TextStyle(fontSize: 16),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/order-tracking',
                            arguments: {
                              'trackNumber': widget.trackNumber,
                              'service': widget.serviceName,
                              'reference': widget.reference,
                              'createdAt': widget.created_at,
                              'orderId': widget.orderId,
                            });
                      },
                      child: Text(widget.reference,
                          style: const TextStyle(
                              fontSize: 16, fontFamily: 'SFProHeavy')),
                    )
                  ],
                ),
                const Divider(
                  color: Color(0xffe5e5e5),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Service',
                          style: TextStyle(fontSize: 12),
                        ),
                        Text(
                          widget.serviceName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          // widget.price && widget.price>=0?
                          widget.price,
                          // priceFormatter.format(widget.price.toString()):"",
                          style: TextStyle(fontWeight: FontWeight.bold),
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
                        const Text(
                          'Order date',
                          style: TextStyle(fontSize: 12),
                        ),
                        Text(
                          widget.created_at,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                    Text(
                      widget.status.capitalize(),
                      style: TextStyle(
                          fontSize: 16,
                          color: widget.status != 'completed'
                              ? const Color(0xffF5A470)
                              : const Color(0xff65BCA4)),
                    )
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 40,
          )
        ],
      );
    } else {
      return Padding(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/order-tracking', arguments: {
                  'trackNumber': widget.trackNumber,
                  'service': widget.serviceName,
                  'reference': widget.reference,
                  'createdAt': widget.created_at,
                  'orderId': widget.orderId,
                });
              },
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: const Color(0xffD9D9D9),
                        borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Order No.',
                          style: Styles.policyParagraphStyle,
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/order-tracking',
                                arguments: {
                                  'trackNumber': widget.trackNumber,
                                  'service': widget.serviceName,
                                  'reference': widget.reference,
                                  'createdAt': widget.created_at,
                                  'orderId': widget.orderId,
                                });
                          },
                          child: Text(widget.reference,
                              style: TextStyle(
                                  fontSize: 14, fontFamily: 'PoppinsBold')),
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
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
                                Text(
                                  'Service',
                                  style: Styles.policyParagraphStyle
                                      .copyWith(color: Colors.grey),
                                ),
                                Text(
                                  widget.serviceName,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                )
                              ],
                            ),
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
                                  'Order date',
                                  style: Styles.policyParagraphStyle
                                      .copyWith(color: Colors.grey),
                                ),
                                Text(
                                  formatDate(widget.created_at),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                )
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                              decoration: BoxDecoration(
                                  color: widget.status != 'completed'
                                      ? const Color(0xffF5A470)
                                      : const Color(0xff65BCA4),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Text(
                                widget.status.capitalize(),
                                style: const TextStyle(
                                    fontSize: 10, color: Colors.white),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 10,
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
}

extension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${this.substring(1)}";
  }
}
