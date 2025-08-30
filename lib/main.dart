import 'package:flutter/material.dart';
import 'package:widget_application1/Column_Row.dart';
import 'package:widget_application1/Column_Row2.dart';
import 'package:widget_application1/Column_Widget.dart';
import 'package:widget_application1/Container_Alignment.dart';
import 'package:widget_application1/Container_Button.dart';
import 'package:widget_application1/ListView_Widget.dart';
import 'package:widget_application1/OVO.dart';
import 'package:widget_application1/OVO2.dart';
import 'package:widget_application1/ScaffoldWidget.dart';
import 'package:widget_application1/ScaffoldWidget2.dart';
import 'package:widget_application1/Tab_listView_Widget.dart';
import 'package:widget_application1/container_Transform.dart';
import 'package:widget_application1/dialog.dart';
import 'package:widget_application1/imageWidget.dart';
import 'package:widget_application1/textWidget.dart';
import 'package:widget_application1/timePickers.dart';
import 'Cupertino.dart';
import 'button.dart';
import 'input.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widge Application',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: InputWidget(),
      home: ColumnRow()
    );
  }
}
