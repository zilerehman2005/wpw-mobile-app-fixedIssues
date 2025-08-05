import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/Views/Components/order_history_panel.dart';
import 'package:wpw/Views/Components/step_progress_indicator.dart';
import 'package:wpw/Views/Components/tracking_bloc.dart';

class OrderTracking extends StatefulWidget {
  const OrderTracking({super.key});

  @override
  State<OrderTracking> createState() => _OrderTrackingState();
}

class _OrderTrackingState extends State<OrderTracking> {
  ApiService apiService = ApiService();
  Map<String, dynamic> orderData = {};
  String serviceName = 'Apartment Service';
  String reference = '';
  String orderDate = '';
  int orderId = 0;

  Future<void> initData(Map<String, dynamic> data) async {
    orderData = await apiService.trackOrder(data['trackNumber']);
    setState(() {
      serviceName = '${data['service']} Service';
      reference = data['reference'];
      orderDate = data['createdAt'];
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is Map<String, dynamic>) {
        initData(args);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, dynamic>) {
      orderId = args['orderId'];
    }
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: Platform.isIOS ? Text(serviceName) : const Text(''),
          actions: [
            Builder(
              builder: (context) => IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Platform.isIOS
                    ? const Icon(Icons.close)
                    : const Icon(Icons.cancel_outlined),
              ),
            )
          ]),
      body: SlidingUpPanel(
        minHeight: Platform.isIOS ? 20 : 100,
        maxHeight: 400,
        color: const Color(0xffD9D9D9),
        borderRadius: Platform.isAndroid
            ? const BorderRadius.only(
                topRight: Radius.circular(15), topLeft: Radius.circular(15))
            : null,
        panel: OrderHistoryPanel(orderId: orderId),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (Platform.isIOS)
                LinearProgressIndicator(
                  value: (orderData.containsKey('data') &&
                          orderData['data']['status'] == 'new')
                      ? 0.2
                      : (orderData.containsKey('data') &&
                              orderData['data']['status'] == 'prepared')
                          ? 0.5
                          : (orderData.containsKey('data') &&
                                  orderData['data']['status'] == 'started')
                              ? 0.7
                              : (orderData.containsKey('data') &&
                                      orderData['data']['status'] ==
                                          'completed')
                                  ? 1
                                  : 0,
                  backgroundColor: const Color(0xffE5E5E5),
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(15),
                ),
              if (Platform.isAndroid)
                Text(
                  serviceName,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              SizedBox(
                height: Platform.isIOS ? 50 : 30,
              ),
              Text(
                reference,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              if (Platform.isAndroid)
                Column(
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    StepProgressIndicator(
                      totalSteps: 4,
                      currentStep: (orderData.containsKey('data') &&
                              orderData['data']['status'] == 'new')
                          ? 1
                          : (orderData.containsKey('data') &&
                                  orderData['data']['status'] == 'prepared')
                              ? 2
                              : (orderData.containsKey('data') &&
                                      orderData['data']['status'] == 'started')
                                  ? 3
                                  : (orderData.containsKey('data') &&
                                          orderData['data']['status'] ==
                                              'completed')
                                      ? 5
                                      : 0,
                    ),
                  ],
                ),
              const SizedBox(
                height: 50,
              ),
              if (orderData.containsKey('data') &&
                  orderData['data']['status'] == 'new')
                TrackingBloc(
                  nextStep: orderData['data']['dayNextStep'] ?? '',
                  status: orderData['data']['status'],
                  date: orderDate,
                  image: 'assets/images/track_your_order_A.json',
                  text: 'Paint Service Request Received',
                ),
              if (orderData.containsKey('data') &&
                  orderData['data']['status'] == 'prepared')
                TrackingBloc(
                  nextStep: orderData['data']['dayNextStep'] ?? '',
                  status: orderData['data']['status'],
                  date: orderDate,
                  image: 'assets/images/track_your_order_B.json',
                  text: 'Painter Allocated & Paint Purchase',
                ),
              if (orderData.containsKey('data') &&
                  orderData['data']['status'] == 'started')
                TrackingBloc(
                  nextStep: orderData['data']['dayNextStep'] ?? '',
                  status: orderData['data']['status'],
                  date: orderDate,
                  image: 'assets/images/track_your_order_C.json',
                  text: 'Job Started',
                ),
              if (orderData.containsKey('data') &&
                  orderData['data']['status'] == 'completed')
                TrackingBloc(
                  nextStep: '',
                  status: orderData['data']['status'],
                  date: orderDate,
                  image: 'assets/images/track_your_order_D.json',
                  text: 'Job Is Done',
                )
            ],
          ),
        ),
      ),
    ));
  }
}
