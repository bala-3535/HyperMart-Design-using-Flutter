import 'package:flutter/material.dart';

Widget titleBar({required String title}) {
  return Row(
    children: [
      Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
      Spacer(),

      Icon(
        Icons.arrow_forward_ios_rounded,
        size: 20,
        color: Colors.grey.shade500,
      ),
    ],
  );
}
