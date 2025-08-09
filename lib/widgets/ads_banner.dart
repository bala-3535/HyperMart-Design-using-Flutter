import 'package:flutter/material.dart';

class AdsBanner extends StatelessWidget {
  const AdsBanner({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      width: 250,
      height: 180,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: SizedBox(
        width: 240,
        height: 170,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(image, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
