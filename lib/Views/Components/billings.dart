import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:wpw/Controllers/auth_controller.dart';
import 'package:wpw/Controllers/stripe_controller.dart';
import 'package:wpw/Services/stripe_service.dart';
import 'package:wpw/Views/Components/card_bloc.dart';
import 'package:wpw/styles.dart';
import 'package:logger/logger.dart';

import 'Payments_history.dart';

final logger = Logger();

class Billings extends StatefulWidget {
  const Billings({super.key});

  @override
  State<Billings> createState() => _BillingsState();
}

class _BillingsState extends State<Billings> {
  StripeController stripeController = StripeController();
  StripeService stripeService = StripeService();
  AuthController authController = AuthController();
  CardFieldInputDetails? _cardDetails;
  late Future<List<dynamic>> cardList;
  dynamic stripeCustomer = [];
  bool isLoading = false;

  Future<void> _saveCard() async {
    if (_cardDetails == null || !_cardDetails!.complete) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter complete card details",
              textAlign: TextAlign.center),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    final user = await authController.getUser();

    logger.i('user: $user');

    final response =
        await stripeService.createSetupIntent(user['stripe_customer_id']);
    logger.i('stripeService.createSetupIntent: $response');

    final clientSecret = response['client_secret'];
    logger.i('clientSecret: $clientSecret');

    final setupIntentResult = await Stripe.instance.confirmSetupIntent(
        paymentIntentClientSecret: clientSecret,
        params: const PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(),
        ));

    Navigator.pop(context);
    logger.i("setupIntentResult $clientSecret");

    if (setupIntentResult.status == 'Succeeded') {
      setState(() {
        cardList = _fetchData();
      });
      logger.i("Succeeded ");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Card added successfully", textAlign: TextAlign.center),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("An error has occured, please try again later",
              textAlign: TextAlign.center),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void showAddingCard() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Enter Card Details",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                CardField(
                  decoration: Platform.isIOS
                      ? Styles.inputBasicsIos
                      : Styles.inputBasicsAndroid,
                  onCardChanged: (card) {
                    _cardDetails = card;
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: Styles.iOSButtonStyle,
                  onPressed: !isLoading
                      ? () {
                          setState(() {
                            isLoading = true;
                          });
                          _saveCard();
                          setState(() {
                            isLoading = false;
                          });
                        }
                      : null,
                  child: !isLoading
                      ? Platform.isIOS
                          ? Text("Save Card")
                          : Text(
                              "Save Card".toUpperCase(),
                              style: Styles.androidButtonTextStyle,
                            )
                      : SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(),
                        ),
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> getCardLists() async {
    await getStripeCustomerData();
    setState(() {
      cardList = _fetchData();
    });
  }

  Future<List<dynamic>> _fetchData() async {
    final res = await stripeController.getCustomerCards();
    stripeCustomer = await stripeController.getCustomer();
    return res;
  }

  Future<void> getStripeCustomerData() async {
    stripeCustomer = await stripeController.getCustomer();
  }

  @override
  void initState() {
    super.initState();
    cardList = _fetchData();
    //TODO: Adjust the query to show all cards
    stripeController.getCustomerCharges();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(
          height: 20,
        ),
        const Text(
          'Cards',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          textAlign: TextAlign.left,
        ),
        const SizedBox(
          height: 10,
        ),
        FutureBuilder<List<dynamic>>(
          future: cardList,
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
              return Text('Error: ${snapshot.error}');
            } else {
              if (snapshot.data == null || snapshot.data?.length == 0) {
                return const Center(
                  child: Text('No cards'),
                );
              } else {
                List<dynamic> orders = snapshot.data!;
                return ListView.builder(
                    itemCount: orders.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final card = snapshot.data![index];
                      return CardBloc(
                        customerId: stripeCustomer['id'],
                        fetchData: getCardLists,
                        data: card,
                        defaultPaymentMethodId:
                            stripeCustomer['invoice_settings']
                                ['default_payment_method'],
                      );
                    });
              }
            }
          },
        ),
        SizedBox(
          height: 20,
        ),
        GestureDetector(
          onTap: () {
            showAddingCard();
          },
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add),
              SizedBox(
                width: 15,
              ),
              Text(
                'Add payment method',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              )
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        const Text(
          'Payment History',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          textAlign: TextAlign.left,
        ),
        const SizedBox(
          height: 20,
        ),
        PaymentsHistory()
      ],
    );
  }
}
