import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';

class TrackingBloc extends StatelessWidget {
  final String image;
  final String date;
  final String text;
  final String status;
  final String nextStep;

  const TrackingBloc(
      {super.key,
      required this.image,
      required this.text,
      required this.date,
      required this.status,
      required this.nextStep});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Lottie.asset(
          image,
        ),
        const SizedBox(
          height: 50,
        ),
        Text(
          'Date: $date',
          style: const TextStyle(fontSize: 10, color: Colors.black45),
        ),
        const SizedBox(
          height: 15,
        ),
        Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        if (status != 'completed')
          Text(
            'Expected time for the next step:\n $nextStep',
            textAlign: TextAlign.center,
          ),
        if (status == 'completed')
          const Text(
            'The job successfully cleared our Quality Control assessment.',
            textAlign: TextAlign.center,
          ),
      ],
    );
  }
}
