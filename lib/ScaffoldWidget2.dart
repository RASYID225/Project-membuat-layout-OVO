import 'package:flutter/material.dart';

class Scaffoldwidget2 extends StatelessWidget {
  Scaffoldwidget2({super.key});

    int _count = 0;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
          title: Text('Sample Code'),
        ),
        body: Center(
          child: Text('You have pressed the button $_count times.'),
        ),
        bottomNavigationBar: BottomAppBar(
          child: Container(
            height: 50.0,
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => 0, tooltip: 'Increment Counter',
          child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: 
      FloatingActionButtonLocation.centerDocked,
    ); 
  }
}