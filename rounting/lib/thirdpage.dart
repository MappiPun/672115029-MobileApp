import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Thirdpage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ThirdPage"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(children: [Text("This is Third Page")]),
    );
  }
}
