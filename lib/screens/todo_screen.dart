// lib/screens/todo_screen.dart
import 'package:flutter/material.dart';
import '../models/task_management.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final TodoList _todoList = TodoList();
  final TextEditingController _taskController = TextEditingController();

  void _addTask() {
    if (_taskController.text.trim().isNotEmpty) {
      setState(() {
        _todoList.addTask(Task(_taskController.text.trim(), ''));
        _taskController.clear();
      });
    }
  }

  void _deleteTask(String title) {
    setState(() {
      _todoList.deleteTask(title);
    });
  }

  void _toggleTask(String title) {
    setState(() {
      _todoList.toggleTaskCompletion(title);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('3. Lista de Tareas')),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: const InputDecoration(hintText: 'Nueva tarea...'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.blue),
                  onPressed: _addTask,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _todoList.tasks.length,
              itemBuilder: (context, index) {
                final task = _todoList.tasks[index];
                return ListTile(
                  leading: Checkbox(
                    value: task.completed,
                    onChanged: (bool? value) => _toggleTask(task.title),
                  ),
                  title: Text(
                    task.title,
                    style: TextStyle(
                      decoration: task.completed ? TextDecoration.lineThrough : TextDecoration.none,
                      color: task.completed ? Colors.grey : Colors.black,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteTask(task.title),
                  ),
                  onTap: () => _toggleTask(task.title),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}