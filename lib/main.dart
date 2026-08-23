import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:xo_app/home_view.dart';

void main() {
  runApp(XO());
}

class XO extends StatelessWidget {
  const XO({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeView());
  }
}
