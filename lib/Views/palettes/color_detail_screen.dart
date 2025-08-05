import 'dart:io';

import 'package:flutter/material.dart';
import 'package:wpw/Services/stripe_service.dart';
import 'package:wpw/styles.dart';

class ColorDetailScreen extends StatefulWidget {
  final Map<String, dynamic> colorData;
  final List<dynamic> allShades;
  final int currentIndex;
  final Function(Map<String, dynamic>) onColorSelected;

  const ColorDetailScreen({
    Key? key,
    required this.colorData,
    required this.allShades,
    required this.currentIndex,
    required this.onColorSelected,
  }) : super(key: key);

  @override
  State<ColorDetailScreen> createState() => _ColorDetailScreenState();
}

class _ColorDetailScreenState extends State<ColorDetailScreen> {
  late int currentIndex;
  late Styles styles;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.currentIndex;
    styles = Styles();
  }

  void goToNextColor() {
    setState(() {
      if (currentIndex < widget.allShades.length - 1) {
        currentIndex++;
      }
    });
  }

  void goToPreviousColor() {
    setState(() {
      if (currentIndex > 0) {
        currentIndex--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentColor = widget.allShades[currentIndex];
    final colorCode = currentColor['code'];
    final colorName = currentColor['name'];
    logger.i(colorCode);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Choose Your Color'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Main color display area
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: styles.hexToColor(colorCode),
              ),
            ),
          ),

          // Color info and navigation
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              children: [
                // Color name and code
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    currentIndex > 0
                        ? IconButton(
                            icon: const Icon(Icons.arrow_back_ios),
                            onPressed:
                                currentIndex > 0 ? goToPreviousColor : null,
                            color:
                                currentIndex > 0 ? Colors.black : Colors.grey,
                          )
                        : SizedBox(
                            width: 50,
                          ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          colorName,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        // Text(
                        //   colorCode,
                        //   style: const TextStyle(
                        //       fontSize: 24, fontWeight: FontWeight.bold),
                        // ),
                        const SizedBox(height: 8),
                        Text(
                          '#${colorCode.substring(1)}',
                          style:
                              const TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                    currentIndex < widget.allShades.length - 1
                        ? IconButton(
                            icon: const Icon(Icons.arrow_forward_ios),
                            onPressed:
                                currentIndex < widget.allShades.length - 1
                                    ? goToNextColor
                                    : null,
                            color: currentIndex < widget.allShades.length - 1
                                ? Colors.black
                                : Colors.grey,
                          )
                        : SizedBox(
                            width: 50,
                          ),
                  ],
                ),

                const SizedBox(height: 24),

                // Navigation arrows and select button
                Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Left arrow
                    // IconButton(
                    //   icon: const Icon(Icons.arrow_back_ios),
                    //   onPressed: currentIndex > 0 ? goToPreviousColor : null,
                    //   color: currentIndex > 0 ? Colors.black : Colors.grey,
                    // ),
                    //
                    // Select button
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          widget.onColorSelected(currentColor);
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 16),
                        ),
                        child: Text(
                          Platform.isIOS ? 'Select Color' : 'SELECT COLOR',
                          style: Platform.isAndroid
                              ? const TextStyle(fontWeight: FontWeight.bold)
                              : null,
                        ),
                      ),
                    ),

                    // Right arrow
                    // IconButton(
                    //   icon: const Icon(Icons.arrow_forward_ios),
                    //   onPressed: currentIndex < widget.allShades.length - 1 ? goToNextColor : null,
                    //   color: currentIndex < widget.allShades.length - 1 ? Colors.black : Colors.grey,
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
