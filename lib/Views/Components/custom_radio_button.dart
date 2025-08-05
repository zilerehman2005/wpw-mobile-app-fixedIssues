import 'dart:io';

import 'package:flutter/material.dart';

class CustomRadioButton<T> extends StatelessWidget {
  final T value;
  final T groupValue;
  final ValueChanged<T> onChanged;
  final double width;
  final double height;

  CustomRadioButton(
      {required this.value,
      required this.groupValue,
      required this.onChanged,
      this.width = 26,
      this.height = 26});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          onChanged(this.value);
        },
        child: Container(
          height: this.height,
          width: this.width,
          decoration: const ShapeDecoration(
            shape: CircleBorder(),
            color: Colors.black,
          ),
          child: Center(
            child: Container(
              height: Platform.isIOS ? this.height - 2 : this.height - 4,
              width: Platform.isIOS ? this.width - 2 : this.width - 4,
              decoration: ShapeDecoration(
                shape: const CircleBorder(),
                color: value == groupValue
                    ? const Color(0xff65BCA4)
                    : Theme.of(context).scaffoldBackgroundColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
