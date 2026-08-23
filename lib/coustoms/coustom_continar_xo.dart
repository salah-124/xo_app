import 'package:flutter/material.dart';

class CoustomContinarXo extends StatelessWidget {
  const CoustomContinarXo({super.key, required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 164,
      height: 164,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(36),
        image: DecorationImage(image: AssetImage(image)),
      ),
    );
  }
}
