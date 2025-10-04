import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todoey_flutter/models/task.dart';
import 'package:todoey_flutter/models/task_data.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.isChecked,
    required this.title,
    required this.task,
    required this.checkboxCallback,
  });
  final String title;
  final Task task;
  final bool isChecked;
  final void Function(bool?) checkboxCallback;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Dismissible(
          key: ValueKey(task),
          onDismissed: (direction) {
            Provider.of<TaskData>(context, listen: false).deleteTask(task);
          },
          child: ListTile(
            title: Text(
              title,
              style: TextStyle(
                decoration: isChecked ? TextDecoration.lineThrough : null,
              ),
            ),
            trailing: Checkbox(
              activeColor: Colors.lightBlueAccent,
              value: isChecked,
              onChanged: checkboxCallback,
            ),
          ),
        ),
      ],
    );
  }
}
