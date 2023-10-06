import 'package:flutter/material.dart';

class TodaPage extends StatefulWidget {
  const TodaPage({super.key});

  @override
  State<TodaPage> createState() => _TodaPageState();
}

class _TodaPageState extends State<TodaPage> {
  TextEditingController myController = TextEditingController();

  String _greetingMessage = '';

  void greetUser() {
    String newUser = myController.text;
    setState(() {
      _greetingMessage = "Hey " + newUser;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_greetingMessage),
            TextField(
              controller: myController,
              decoration: InputDecoration(
                  border: OutlineInputBorder(), hintText: 'Type your Name'),
            ),
            ElevatedButton(onPressed: greetUser, child: Text('Greet User'))
          ],
        ),
      )),
    );
  }
}
