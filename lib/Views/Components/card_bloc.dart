import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wpw/Services/stripe_service.dart';

class CardBloc extends StatefulWidget {
  final String customerId;
  final Map<String, dynamic> data;
  final dynamic defaultPaymentMethodId;
  final Function fetchData;

  const CardBloc(
      {super.key,
      required this.data,
      required this.defaultPaymentMethodId,
      required this.fetchData,
      required this.customerId});

  @override
  State<CardBloc> createState() => _CardBlocState();
}

class _CardBlocState extends State<CardBloc> {
  StripeService stripeService = StripeService();
  bool isDefaultLoading = false;
  bool isDeleteLoading = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.credit_card_rounded),
                const SizedBox(
                  width: 10,
                ),
                const Text('••••',style: TextStyle(fontWeight: FontWeight.bold),),
                const SizedBox(
                  width: 10,
                ),
                Text(widget.data['card']['last4'],style: TextStyle(fontWeight: FontWeight.bold),),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                widget.defaultPaymentMethodId != widget.data['id']
                    ? Row(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              setState(() {
                                isDefaultLoading = true;
                              });
                              await stripeService.updateDefaultPaymentId(
                                  widget.customerId, widget.data['id']);
                              widget.fetchData();
                            },
                            child: !isDefaultLoading
                                ? const Text(
                                    'Make default',
                                    style: TextStyle(
                                      color: Color(0xff5D9FD6),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  )
                                : const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Color(0xff5D9FD6),
                                    ),
                                  ),
                          ),
                          const SizedBox(
                            width:40,
                          ),
                          GestureDetector(
                            onTap: () async {
                              setState(() {
                                isDeleteLoading = true;
                              });
                              await stripeService
                                  .detachPaymentMethodId(widget.data['id']);
                              widget.fetchData();
                            },
                            child: !isDeleteLoading
                                ? const Text('Remove',
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ))
                                : const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.red,
                                    ),
                                  ),
                          ),
                        ],
                      )
                    : SvgPicture.asset(
                        'assets/images/default-payment.svg',
                      )
              ],
            )
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        Divider()
      ],
    );
  }
}
