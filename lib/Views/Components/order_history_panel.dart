import 'dart:io';

import 'package:flutter/material.dart';
import 'package:wpw/Controllers/order_controller.dart';
import 'package:wpw/globals.dart';

class OrderHistoryPanel extends StatefulWidget {
  final int orderId;

  const OrderHistoryPanel({super.key, required this.orderId});

  @override
  State<OrderHistoryPanel> createState() => _OrderHistoryPanelState();
}

class _OrderHistoryPanelState extends State<OrderHistoryPanel> {
  OrderController orderController = OrderController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, dynamic>) {
      orderId = args['orderId'];
    }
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
                    borderRadius:
                        const BorderRadius.all(Radius.circular(12.0))),
              ),
            ],
          ),
          const SizedBox(
            height: 30,
          ),
          Text(
            'Service History',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: Platform.isAndroid ? TextAlign.center : TextAlign.start,
          ),
          const SizedBox(
            height: 20,
          ),
          FutureBuilder<List<dynamic>>(
              future: orderController.getOrderHistory(orderId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Text('Loading...');
                } else if (snapshot.hasError) {
                  return const Text('Loading...');
                } else if (snapshot.hasData) {
                  List<dynamic> data = snapshot.data!;
                  return ListView.builder(
                    itemCount: data.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final history = data[index];
                      return Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Step ${history['step']}',
                                      style: TextStyle(fontSize: 12)),
                                  Text(history['label'],
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                              Text(history['date'],
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                          SizedBox(
                            height: 20,
                          )
                        ],
                      );
                    },
                  );
                } else {
                  return const Text('No data found');
                }
              }),
        ],
      ),
    );
  }
}
