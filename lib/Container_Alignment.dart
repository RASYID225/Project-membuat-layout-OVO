import 'package:flutter/material.dart';

class ContainerAlignment extends StatelessWidget {
  const ContainerAlignment({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Contoh Alignment")),
        body: Container(
          alignment: Alignment.center,
          margin: EdgeInsets.all(50),
          padding: EdgeInsets.only(left: 10),
          height: 250,
          width: 300,
          child: Text('Semangat Belajar', style: TextStyle(fontSize: 20)),
          color: const Color.fromARGB(255, 130, 163, 255),
        ),
      ),
    );
  }
}
