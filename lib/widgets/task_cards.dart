import 'package:flutter/material.dart';

class TaskCards extends StatelessWidget {
  // const TaskCards({super.key});
  final int taskNumber;
  final String title;
  final String date;
  final bool isCompleted;

  const TaskCards({
    super.key,
    required this.taskNumber,
    required this.title,
    required this.date,
    this.isCompleted = false,

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration:BoxDecoration(
        gradient: LinearGradient(
        colors: [
      Color(0xFF4F43F8),
      Color(0xFF6A5CFF),
           ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
  ),
        color:Color(0xFF4F43F8),
        borderRadius:BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color:Colors.black12,
            blurRadius:10,
            offset: Offset(0, 4),
          ),
        ],
      ),
            child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "Task #$taskNumber",
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Icon(
                isCompleted ? Icons.check_circle : Icons.access_time,
                color: Colors.white,
                size: 16,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          const Spacer(),
          Text(
            date,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.white70,
            ),
          ),
          Text(
            isCompleted ? 'Completed' : 'In Progress',
            style: TextStyle(
              fontSize: 11,
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),  
    );
  }
}