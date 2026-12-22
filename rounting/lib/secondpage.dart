import 'package:flutter/material.dart';

import 'nav_button.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    final message =
        ModalRoute.of(context)?.settings.arguments as String? ?? 'No data';

    return Scaffold(
      appBar: AppBar(
        title: Text("Second Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text("This is Second Page"),
            Text("The submitted data $message"),
            NavButton(label: "Go to Main Page", routeName: '/'),
            NavButton(label: "Go to Second Page", routeName: '/page2'),
            NavButton(label: "Go to Third Page", routeName: '/page3'),
          ],
        ),
      ),
    );
  }
}
