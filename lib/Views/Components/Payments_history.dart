// ignore: file_names
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:wpw/Models/Payments.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/Views/Components/payment_bloc.dart';

class PaymentsHistory extends StatefulWidget {
  const PaymentsHistory({super.key});

  @override
  State<PaymentsHistory> createState() => _OrdersState();
}

class _OrdersState extends State<PaymentsHistory>
    with AutomaticKeepAliveClientMixin {
  ApiService apiService = ApiService();
  Future<List<Payments>>? _paymentHistory;
  final logger = Logger();
  @override
  void initState() {
    super.initState();
    _fetchHistory();
  }

  void _fetchHistory() {
    _paymentHistory = apiService.getPaymentHistory();
  }

  Future<void> _refreshOrders() async {
    setState(() {
      _fetchHistory();
    });
    _fetchHistory;
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SingleChildScrollView(
      child: FutureBuilder<List<Payments>>(
        future: _paymentHistory,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: SizedBox(
                width: 50,
                height: 50,
                child: CircularProgressIndicator(),
              ),
            );
          } else if (snapshot.hasError) {
            return const Text('No orders');
          } else {
            if (snapshot.data == null || snapshot.data!.isEmpty) {
              return const Center(
                child: Text('No orders'),
              );
            } else {
              List<Payments> payments = snapshot.data!;
              return RefreshIndicator(
                onRefresh: _refreshOrders,
                child: ListView.builder(
                    itemCount: payments.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final order = snapshot.data![index];

                      // return Container();
                      return PaymentBloc(
                        payments: order,
                      );
                    }),
              );
            }
          }
        },
      ),
    );
  }
}
