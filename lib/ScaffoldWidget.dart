import 'package:flutter/material.dart';

class Scaffoldwidget extends StatelessWidget {
  const Scaffoldwidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon:Icon(Icons.menu),
          onPressed:() {
            // Action for menu button
          }, 
        ),
        title:Text('Scaffold Widget Example'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout_sharp),
            onPressed: () {
              // Action for add button
            },
          ),
          IconButton(
            icon: Icon(Icons.arrow_drop_down),
            onPressed: () {
              // Action for Search button
            }, 
          ),
        ],
      ),
      body: Padding(padding: EdgeInsets.all(8.0),child: Text('data') ,),
    );
  }
}
