import 'package:flutter/material.dart';

class CoustomGridView extends StatefulWidget {
  const CoustomGridView({super.key});

  @override
  State<CoustomGridView> createState() => _CoustomGridViewState();
}

class _CoustomGridViewState extends State<CoustomGridView> {
  String image = '';
  List<String> images = List.filled(9, '');
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 1,
          crossAxisSpacing: 1,
        ),
        itemCount: 9,
        itemBuilder: (context, index) {
          final image = images[index];
          return GestureDetector(
            onTap: () {
              setState(() {
                images[index] = 'assets/x.png';
              });
            },
            onDoubleTap: () {
              setState(() {
                images[index] = 'assets/o.png';
              });
            },
            child: Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                image: DecorationImage(image: AssetImage(image)),
              ),
            ),
          );
        },
      ),
    );
  }
}
