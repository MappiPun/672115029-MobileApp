import 'package:flutter/material.dart';

import 'secondpage.dart';

class Thirdpage extends StatefulWidget {
  final int num;
  final String text;
  final bool boolean;

  Thirdpage({
    super.key,
    required this.num,
    required this.text,
    required this.boolean,
  });

  @override
  State<Thirdpage> createState() => _ThirdpageState();
}

class _ThirdpageState extends State<Thirdpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Third Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text("Third Page"),
            SizedBox(height: 24),
            Text('''
num: ${widget.num},
text: ${widget.text},
boolean: ${widget.boolean}
'''),
            SizedBox(height: 24),
            btntoMainPage(context),
            btntoSecondPage(context),
            btnBack(context),
          ],
        ),
      ),
    );
  }

  Widget btntoMainPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
    child: Text("Go to Main Page"),
  );

  Widget btntoSecondPage(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SecondPage(studentid: 11111)),
        ).then((_) => print("Back from Page 2 to Page 3"));
      },
      child: Text("Go to Second Page"),
    );
  }

  Widget btnBack(BuildContext context) => TextButton(
    onPressed: () => Navigator.pop(context),
    child: Text("Go Back"),
  );
}
