import 'package:flutter/foundation.dart';
import '../models/task_model.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [
    Task(
      id: 1,
      title: 'Review PRs',
      description: 'Review pending pull requests',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      isCompleted: false,
    ),
    Task(
      id: 2,
      title: 'Fix Overflow Bug',
      description: 'Fix UI overflow issues',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      isCompleted: false,
    ),
    Task(
      id: 3,
      title: 'Write Unit Tests',
      description: 'Write tests for new features',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      isCompleted: true,
    ),
    Task(
      id: 4,
      title: 'UI Optimization',
      description: 'Optimize app performance',
      createdAt: DateTime.now(),
      isCompleted: false,
    ),
  ];

  List<Task> get tasks => _tasks;

  List<Task> get activeTasks => _tasks.where((t) => !t.isCompleted).toList();
  List<Task> get completedTasks => _tasks.where((t) => t.isCompleted).toList();

  Task? getTaskById(int id) {
    try {
      return _tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> addTask(Task task) async {
    await Future.delayed(const Duration(seconds: 2)); // Network delay simulation
    _tasks.add(task);
    notifyListeners();
  }

  Future<void> toggleTaskCompletion(int taskId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      final updatedTask = _tasks[index].copyWith(
        isCompleted: !_tasks[index].isCompleted,
      );
      _tasks[index] = updatedTask;
      notifyListeners();
    }
  }

  Future<void> deleteTask(int taskId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }

  Future<void> updateTask(Task updatedTask) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      notifyListeners();
    }
  }
}