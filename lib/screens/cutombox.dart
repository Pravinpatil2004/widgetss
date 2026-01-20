import 'package:flutter/material.dart';

Widget CustomBox(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
      height: 100,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.amber,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [Placeholder(fallbackHeight: 80, fallbackWidth: 80)],
      ),
    ),
  );
}
