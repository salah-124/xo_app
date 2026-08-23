import 'package:flutter/material.dart';

class CoustomText extends StatelessWidget {
  const CoustomText({
    super.key,
    required this.text,
    required this.size,
    this.color = Colors.white,
  });
  final String text;
  final double size;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: size,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}
