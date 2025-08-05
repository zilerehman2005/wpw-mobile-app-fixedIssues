import 'package:flutter/material.dart';
import 'package:wpw/Models/Inquiry.dart';
import 'package:wpw/Services/api_service.dart';
import 'package:wpw/Views/Components/InquiryBloc.dart';

class Inquiries extends StatefulWidget {
  const Inquiries({super.key});

  @override
  State<Inquiries> createState() => _InquiriesState();
}

class _InquiriesState extends State<Inquiries>
    with AutomaticKeepAliveClientMixin {
  final ApiService apiService = ApiService();
  Future<List<Inquiry>?>? _futureInquiries;

  @override
  void initState() {
    super.initState();
    _fetchInquiries();
  }

  void _fetchInquiries() {
    _futureInquiries = apiService.getAllInquiries();
  }

  Future<void> _refreshInquiries() async {
    setState(() {
      _fetchInquiries();
    });
    await _futureInquiries;
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SingleChildScrollView(
      child: FutureBuilder<List<Inquiry>?>(
        future: _futureInquiries,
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
            return const Text('Failed to load inquiries');
          } else {
            if (snapshot.data == null || snapshot.data!.isEmpty) {
              return const Center(
                child: Text('No inquiries'),
              );
            } else {
              List<Inquiry> inquiries = snapshot.data!;
              return RefreshIndicator(
                onRefresh: _refreshInquiries,
                child: ListView.builder(
                  itemCount: inquiries.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final inquiry = inquiries[index];
                    return InquiryBloc(
                      key: ValueKey(inquiry.id),
                      created_at: inquiry.createdAt,
                      reference: inquiry?.reference ?? 'N/A',
                      serviceName: inquiry.service,
                      status: inquiry.status,
                      price: '', // No totalPrice in Inquiry model
                      orderId: inquiry.id,
                      trackNumber:
                          '', // Optional: leave empty or remove from OrderBloc
                    );
                  },
                ),
              );
            }
          }
        },
      ),
    );
  }
}
