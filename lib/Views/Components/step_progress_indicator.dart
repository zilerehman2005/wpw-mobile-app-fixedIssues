import 'package:flutter/material.dart';

class StepProgressIndicator extends StatelessWidget {
  final int totalSteps;
  final int currentStep;
  final double circleSize;
  final Color activeColor;
  final Color inactiveColor;
  final double strokeWidth;

  const StepProgressIndicator({
    super.key,
    this.totalSteps = 4,
    this.currentStep = 1,
    this.circleSize = 26,
    this.activeColor = const Color(0xffD9D9D9),
    this.inactiveColor = Colors.black,
    this.strokeWidth = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        totalSteps,
        (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 25),
          width: circleSize,
          height: circleSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: inactiveColor,
              width: index == currentStep - 1 ? 4 : strokeWidth,
            ),
            color: index < currentStep
                ? index == currentStep - 1
                    ? activeColor
                    : Color(0xff65BCA4)
                : Colors.transparent,
          ),
        ),
      ),
    );
  }
}
