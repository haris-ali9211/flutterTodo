import 'package:flutter/material.dart';
import 'package:flutter_todo/components/my_button.dart';

class DialogModel extends StatelessWidget {
  final controler;
  const DialogModel({super.key, required this.controler});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow,
      content: Container(
        height: 120,
        child: Column(children: [
          TextField(
            controller: controler,
            decoration: InputDecoration(
                border: OutlineInputBorder(), hintText: 'Add a new Task'),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              MyButton(text: 'Save', onPressed: () {}),
              const SizedBox(
                width: 3,
              ),
              MyButton(text: 'Cancel', onPressed: () {})
            ],
          )
        ]),
      ),
    );
  }
}
