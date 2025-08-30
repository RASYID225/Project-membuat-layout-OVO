import 'package:flutter/material.dart';

class Textwidget extends StatelessWidget {
  const Textwidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Hello word",
      style: TextStyle(
        fontSize: 20,
        color: Colors.red,
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.italic,
        letterSpacing: 2.0,
        wordSpacing: 4.0,
        shadows: [
          Shadow(
            color: Colors.black54,
            offset: Offset(2.0, 2.0),
            blurRadius: 3.0,
          ),
        ],
      ),
    );
  }
}
