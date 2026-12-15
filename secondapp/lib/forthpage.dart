import 'package:flutter/material.dart';

import 'thirdpage.dart';

class ForthPage extends StatelessWidget {
  final num telephonenumber;
  ForthPage({super.key, required this.telephonenumber});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Forth Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text('telephone_number: $telephonenumber'),
            SizedBox(height: 24),
            btntoThirdPage(context),
            btnBack(context),
          ],
        ),
      ),
    );
  }

  Widget btntoThirdPage(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                Thirdpage(num: 0, text: 'from forth page', boolean: true),
          ),
        ).then((_) => print("Back from Page 4 to Page 3"));
      },
      child: Text("Go to Third Page"),
    );
  }

  Widget btnBack(BuildContext context) => TextButton(
    onPressed: () => Navigator.pop(context),
    child: Text("Go Back"),
  );
}
