import 'package:flutter/material.dart';
import 'package:wpw/Models/Order.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/Views/Components/order_bloc.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> with AutomaticKeepAliveClientMixin{
  ApiService apiService = ApiService();
  Future<List<Order>>? _futureOrders;

  @override
  void initState() {
    super.initState();
    _fetchOrders();
  }

  void _fetchOrders() {
    _futureOrders = apiService.getAllOrders();
  }

  Future<void> _refreshOrders() async {
    setState(() {
      _fetchOrders();
    });
    await _futureOrders;
  }
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SingleChildScrollView(
      child: FutureBuilder<List<Order>>(
        future: _futureOrders,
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
              List<Order> orders = snapshot.data!;
              return RefreshIndicator(
                onRefresh: _refreshOrders,
                child: ListView.builder(
                    itemCount: orders.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final order = snapshot.data![index];
                      return OrderBloc(
                        key: ValueKey(order.id),
                        created_at: order.created_at,
                        trackNumber: order.trackNumber,
                        reference: order.reference,
                        serviceName: order.service,
                        status: order.status,
                        price: order.totalPrice ?? '',
                        orderId: order.id,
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
