import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:xo_app/coustom_sacfold.dart';
import 'package:xo_app/coustoms/coustom_continar_xo.dart';
import 'package:xo_app/coustoms/coustom_text.dart';
import 'package:xo_app/game_play_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => GamePlayView()),
      ),
      child: Scaffold(
        body: CoustomSacfold(
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    child: SvgPicture.asset('assets/Frame 1.svg'),
                  ),
                  Positioned(
                    bottom: 200,
                    right: 40,
                    left: 80,
                    child: CoustomText(text: 'Tix-Tac-Toe', size: 48),
                  ),
                ],
              ),
              Spacer(),
              CoustomText(text: 'Pick who goes first?', size: 36),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CoustomContinarXo(image: 'assets/x.png'),
                  CoustomContinarXo(image: 'assets/o.png'),
                ],
              ),
              Gap(30),
            ],
          ),
        ),
      ),
    );
  }
}
