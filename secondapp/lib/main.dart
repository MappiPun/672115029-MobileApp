import 'package:flutter/material.dart';

import 'secondpage.dart';
import 'thirdpage.dart';
import 'forthpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Page Connection Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Page Connection'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          children: [
            Text("Main Page"),
            btntoSecondPage(context),
            btntoThirdPage(context),
            btntoForthPage(context),
          ],
        ),
      ),
    );
  }

  Widget btntoSecondPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SecondPage(studentid: 11111)),
    ).then((_) => print("Back from Page 2 to Main Page")),
    child: Text("Go to Second Page"),
  );

  Widget btntoThirdPage(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                Thirdpage(num: 0, text: 'from main page', boolean: true),
          ),
        ).then((_) => print("Back from Page 3 to Main Page"));
      },
      child: Text("Go to Third Page"),
    );
  }

  Widget btntoForthPage(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ForthPage(telephonenumber: 444444),
          ),
        ).then((_) => print("Back from Page 4 to Main Page"));
      },
      child: Text("Go to Forth Page"),
    );
  }
}
