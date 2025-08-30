import 'package:flutter/material.dart';

class ContainerButton extends StatelessWidget {
  const ContainerButton({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Contoh Button")),
        body: Container(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.red[900],
            ),
            onPressed: () {},
            child: Text("Button", style: TextStyle(fontSize: 20)),
          ),
          color: Colors.red,
        ),
      ),
    );
  }
}
