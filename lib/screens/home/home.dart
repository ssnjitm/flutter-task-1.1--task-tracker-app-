import 'dart:async';
import 'package:flutter/material.dart';
import 'package:task_one/widgets/task_cards.dart';
import 'package:task_one/widgets/task_section.dart';
import 'package:task_one/widgets/task_status_selector.dart';
import 'package:task_one/widgets/welcome_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0; // 0 = All, 1 = In-progress, 2 = Completed
  bool isLoading = false;
  
  // Sample tasks list
  List<Map<String, dynamic>> tasks = [
    {
      'id': 1,
      'title': 'Review PRs',
      'description': 'Review pending pull requests',
      'createdAt': DateTime.now().subtract(const Duration(days: 2)),
      'isCompleted': false,
    },
    {
      'id': 2,
      'title': 'Fix Overflow Bug',
      'description': 'Fix UI overflow issues',
      'createdAt': DateTime.now().subtract(const Duration(days: 1)),
      'isCompleted': false,
    },
    {
      'id': 3,
      'title': 'Write Unit Tests',
      'description': 'Write tests for new features',
      'createdAt': DateTime.now().subtract(const Duration(days: 3)),
      'isCompleted': true,
    },
    {
      'id': 4,
      'title': 'UI Optimization',
      'description': 'Optimize app performance',
      'createdAt': DateTime.now(),
      'isCompleted': false,
    },
  ];

  // Get filtered tasks based on selected tab
  List<Map<String, dynamic>> get displayedTasks {
    if (_selectedTab == 0) return tasks;
    if (_selectedTab == 1) return tasks.where((t) => !t['isCompleted']).toList();
    return tasks.where((t) => t['isCompleted']).toList();
  }

  // Add task with delay
  Future<void> addTask() async {
    setState(() => isLoading = true);
    
    // Simulate network delay (2 seconds)
    await Future.delayed(const Duration(seconds: 2));
    
    final newTask = {
      'id': DateTime.now().millisecondsSinceEpoch,
      'title': 'Task ${tasks.length + 1}',
      'description': 'New task description',
      'createdAt': DateTime.now(),
      'isCompleted': false,
    };
    
    setState(() {
      tasks.add(newTask);
      isLoading = false;
    });
  }

  // Toggle task completion
  void toggleTaskCompletion(int taskId) {
    setState(() {
      final index = tasks.indexWhere((t) => t['id'] == taskId);
      if (index != -1) {
        tasks[index]['isCompleted'] = !tasks[index]['isCompleted'];
      }
    });
  }

  // Delete task with confirmation
  Future<void> deleteTask(int taskId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text('Are you sure you want to delete this task?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        tasks.removeWhere((t) => t['id'] == taskId);
      });
      
      // Show confirmation
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Task deleted successfully'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) return 'Today';
    if (difference.inDays == 1) return 'Yesterday';
    if (difference.inDays < 7) return '${difference.inDays} days ago';
    return '${date.day}/${date.month}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            "Task Manager Pro",
            style: TextStyle(
              fontSize: 20,
              color: Color(0xFF4F43F8),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.2,
        leading: GestureDetector(
          onTap: () {},
          child: Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(8),
            child: const Icon(
              Icons.menu_open_outlined,
              color: Colors.black,
              size: 28,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7F8),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {},
            child: Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(8),
              alignment: Alignment.center,
              child: const Icon(
                Icons.account_circle_outlined,
                color: Colors.black,
                size: 28,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F7F8),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const WelcomeHeader(),
            const SizedBox(height: 10),
            TaskStatusSelector(
              selectedTab: _selectedTab,
              onTabChanged: (index) {
                setState(() => _selectedTab = index);
              },
            ),
            const SizedBox(height: 10),

            // Horizontal Task Cards Section
            if (displayedTasks.isNotEmpty)
              SizedBox(
                height: 160,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: displayedTasks.length > 3
                      ? 3
                      : displayedTasks.length,
                  itemBuilder: (context, index) {
                    final task = displayedTasks[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: TaskCards(
                        taskNumber: task['id'],
                        title: task['title'],
                        date: _formatDate(task['createdAt']),
                        isCompleted: task['isCompleted'],
                      ),
                    );
                  },
                ),
              ),

            const SizedBox(height: 20),

            // Use TaskSection widget properly
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TaskSection(
                tasks: displayedTasks.map((task) => TaskItem(
                  id: task['id'],
                  title: task['title'],
                  description: task['description'],
                  createdAt: task['createdAt'],
                  isCompleted: task['isCompleted'],
                )).toList(),
                onTaskTap: (taskId) {
                  // Handle task tap if needed
                },
                onToggleCompletion: toggleTaskCompletion,
                onDelete: deleteTask,
              ),
            ),

            // Empty State Message
            if (displayedTasks.isEmpty)
              Container(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    Icon(
                      _selectedTab == 1
                          ? Icons.access_time
                          : _selectedTab == 2
                              ? Icons.check_circle_outline
                              : Icons.task_outlined,
                      size: 80,
                      color: Colors.grey[300],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _selectedTab == 0
                          ? 'No tasks yet'
                          : _selectedTab == 1
                              ? 'No active tasks'
                              : 'No completed tasks',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Tap the + button to add a new task',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: isLoading ? null : addTask,
        backgroundColor: const Color(0xFF4F43F8),
        child: isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

// Simple TaskItem class to pass data to TaskSection
class TaskItem {
  final int id;
  final String title;
  final String description;
  final DateTime createdAt;
  final bool isCompleted;

  TaskItem({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.isCompleted,
  });
}