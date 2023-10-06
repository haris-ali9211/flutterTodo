import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    if (_counter <= 1) {
    } else {
      setState(() {
        _counter--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Number of times button tap',
              style: TextStyle(fontSize: 25),
            ),
            Text(
              _counter.toString(),
              style: TextStyle(fontSize: 45),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                    onPressed: _incrementCounter, child: Text('increment')),
                ElevatedButton(
                    onPressed: _decrementCounter, child: Text('decrement'))
              ],
            )
          ],
        ),
      ),
    );
  }
}
