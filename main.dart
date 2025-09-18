import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(debugShowCheckedModeBanner: false, home: MyHome());
  }
}

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  State<MyHome> createState() => _MyHome();
}

class _MyHome extends State<MyHome> {
  int _counter = 0;
  void increment() {
    setState(() {
      _counter++;
    });
  }

  void decrement() {
    setState(() {
      _counter--;
    });
  }

  void reset() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text("Count: ${_counter.toString()}",
                style:
                    const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            InkWell(
              onTap: increment,
              child: Container(
                padding: const EdgeInsets.all(10),
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(FontAwesomeIcons.plus, size: 30),
              ),
            ),
            InkWell(
              onTap: decrement,
              child: Container(
                padding: const EdgeInsets.all(10),
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(FontAwesomeIcons.minus, size: 30),
              ),
            ),
            InkWell(
              onTap: reset,
              child: Container(
                padding: const EdgeInsets.all(10),
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(FontAwesomeIcons.zero, size: 30),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
