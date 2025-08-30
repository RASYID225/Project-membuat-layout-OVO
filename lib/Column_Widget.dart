import 'package:flutter/material.dart';

class ColumnWidget extends StatelessWidget {
  const ColumnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Contoh Column Widget")),
        body: Row(
          children: [
            Container(
              color: Colors.blueAccent,
              child: FlutterLogo(
                size: 100
                ),
            ),
            Container(
              color: Colors.deepOrangeAccent,
              child: FlutterLogo(
                size: 100
                ),
            ),
            Container(
              color: Colors.tealAccent,
              child: FlutterLogo(
                size: 100
                ),
            ),
          ],
        ),
      ),
    );
  }
}
