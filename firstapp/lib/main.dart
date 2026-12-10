import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firstapp/details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Papon World',
      theme: ThemeData(
        fontFamily: 'maa',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 107, 156, 146),
        ),
      ),
      home: const MyHomePage(title: 'Mappi Shop'),
      debugShowCheckedModeBanner: false,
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
  var price = TextEditingController();
  var amount = TextEditingController();
  var change = TextEditingController();
  double _total = 0;
  double _change = 0;

  @override
  void dispose() {
    price.dispose();
    amount.dispose();
    change.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List mydata = ['Sticker', 'Keychain', 'Postcard'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            titleText(),
            Image.asset("assets/IDK.png", height: 150),
            const SizedBox(height: 20),
            myTextField("price per item", price),
            myTextField("amount of items", amount),
            calculateButton(),
            showTotalText(),
            const SizedBox(height: 20),
            myTextField("get money", change),
            changeCalculateButton(),
            showChangeText(),
            const SizedBox(height: 20),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  leading: const FlutterLogo(),
                  title: Text(mydata[index]),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DetailsPage(),
                      ),
                    );
                  },
                );
              },
              itemCount: mydata.length,
            ),
          ],
        ),
      ),
    );
  }

  Widget titleText() {
    return const Text(
      'Mappi Shop',
      style: TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.italic,
        backgroundColor: Color.fromARGB(255, 196, 240, 219),
        color: Colors.cyan,
      ),
    );
  }

  Widget myTextField(String text, TextEditingController control) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: control,
        style: const TextStyle(fontFamily: 'maa'),
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: text,
          labelStyle: const TextStyle(fontFamily: 'maa'),
        ),
        keyboardType: TextInputType.number,
        inputFormatters: <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly,
        ],
      ),
    );
  }

  Widget calculateButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () {
          if (price.text.isNotEmpty && amount.text.isNotEmpty) {
            setState(() {
              _total = double.parse(price.text) * double.parse(amount.text);
            });
          }
        },
        child: const Text("Calculate Total"),
      ),
    );
  }

  Widget showTotalText() {
    return Text("Total : $_total Baht");
  }

  Widget changeCalculateButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () {
          if (change.text.isNotEmpty) {
            double money = double.parse(change.text);
            if (money < _total) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("money is not enough")),
              );
            } else {
              setState(() {
                _change = money - _total;
              });
            }
          }
        },
        child: const Text("Calculate Change"),
      ),
    );
  }

  Widget showChangeText() {
    return Text("Change : $_change Baht");
  }
}
