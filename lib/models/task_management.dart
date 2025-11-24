// lib/models/task_management.dart
class Task {
  String title;
  String description;
  bool completed;

  Task(this.title, this.description, {this.completed = false});
}

class TodoList {
  final List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  void addTask(Task task) {
    _tasks.add(task);
  }

  void toggleTaskCompletion(String title) {
    try {
      Task task = _tasks.firstWhere((t) => t.title == title);
      task.completed = !task.completed;
    } catch (e) {
      // Manejo de error simple
    }
  }

  void deleteTask(String title) {
    _tasks.removeWhere((t) => t.title == title);
  }
}