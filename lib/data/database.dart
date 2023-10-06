import 'package:hive_flutter/hive_flutter.dart';

class TodoDataBase {
  List todoList = [];

  final _myBox = Hive.box('myBox');
}
