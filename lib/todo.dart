import 'package:flutter/material.dart';

class Todo extends StatelessWidget {
  const Todo({
    super.key, 
    required this.task,
    required this.checkboxOnClick,
  });

  final String task;
  final void Function(bool? value) checkboxOnClick;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Checkbox(value: false, onChanged: checkboxOnClick,),
      Text(task),
    ],);
  }
}