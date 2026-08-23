import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:xo_app/coustom_sacfold.dart';
import 'package:xo_app/coustoms/coustom_grid_view.dart';
import 'package:xo_app/coustoms/coustom_text.dart';
import 'package:xo_app/home_view.dart';

class GamePlayView extends StatefulWidget {
  const GamePlayView({super.key});

  @override
  State<GamePlayView> createState() => _GamePlayViewState();
}

class _GamePlayViewState extends State<GamePlayView> {
 
  int seconds = 90;
  Timer? timer;

  @override
  void initState() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (seconds > 0) {
        setState(() {
          seconds--;
        });
      } else {
        timer.cancel();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeView()),
        );
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CoustomSacfold(
        child: Column(
          children: [
            Gap(80),
            Container(
              width: 400,
              height: 76,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(36),
                color: Colors.white,
              ),
              child: Center(
                child: CoustomText(
                  text: 'Seconds : ${seconds.toString()}',
                  size: 32,
                  color: Colors.black,
                ),
              ),
            ),
            Gap(30),
            CoustomText(text: 'Player 1’s Turn', size: 36),
            Gap(150),
            CoustomGridView(
              
            ),
          ],
        ),
      ),
    );
  }
}
