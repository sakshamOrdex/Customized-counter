import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyHome());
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
            Text("You Pressed this much time", style: TextStyle(fontSize: 20)),
            Text(_counter.toString(), style: TextStyle(fontSize: 30)),
            InkWell(
              onTap: increment,
              child: Container(
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.add, size: 40),
              ),
            ),
            InkWell(
              onTap: decrement,
              child: Container(
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.minimize_outlined, size: 40),
              ),
            ),
            InkWell(
              onTap: reset,
              child: Container(
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.exposure_zero, size: 40),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
