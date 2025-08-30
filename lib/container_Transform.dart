import 'package:flutter/material.dart';

class ContainerTransform extends StatelessWidget {
  const ContainerTransform({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Contoh Transform")),
        body: Container(
          decoration: BoxDecoration(
            image: const DecorationImage(
              image: AssetImage('MOBILku.png'),
              fit: BoxFit.fitWidth,
            ),
            border: Border.all(color: Colors.black, width: 10),
            borderRadius: BorderRadius.circular(100),
          ),
          height: 245,
          width: 560,
          margin: const EdgeInsets.only(left: 40, right: 40, top: 110),
        ),
      ),
    );
  }
}
