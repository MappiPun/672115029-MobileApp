import 'package:flutter/material.dart';

import 'homepage.dart';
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
      title: 'BottomNavigationBar Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'BottomNavigationBar Demo Home Page'),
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
  int _currentIndex = 0;
  var pages = <Widget>[
    const Homepage(),
    const Secondpage(),
    const Thirdpage(),
    const Forthpage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.shifting,
        currentIndex: _currentIndex,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.white70,
        items: btnNavItem(),
        onTap: (index) => setState(() {
          print(index);
          _currentIndex = index;
        }),
      ),
    );
  }

  List<BottomNavigationBarItem> btnNavItem() {
    var itemIcons = [Icons.home, Icons.abc, Icons.cabin, Icons.help];
    var itemLabels = ['Home', 'Second', 'Third', 'Forth'];
    var bgColors = [
      const Color.fromARGB(255, 161, 112, 245),
      const Color.fromARGB(255, 218, 45, 117),
      const Color.fromARGB(255, 52, 199, 184),
      Colors.brown,
    ];

    return List.generate(
      itemIcons.length,
      (index) => BottomNavigationBarItem(
        icon: Icon(itemIcons[index]),
        label: itemLabels[index],
        backgroundColor: bgColors[index],
      ),
    );
  }
}
