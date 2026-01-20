import 'package:flutter/material.dart';

Widget Custombtn(BuildContext context){
  return ElevatedButton(
    onPressed: () {},
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    child: const Text(
      "Click Me",
      style: TextStyle(color: Colors.white, fontSize: 16),
    ),
  );
}