import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // Grey for past exams, light blue for upcoming ones.
    final Color cardColor = exam.isPast
        ? Colors.grey.shade300
        : Colors.lightBlue.shade50;
    final String statusText = exam.isPast ? 'Поминат' : 'Претстои';

    return Card(
      color: cardColor,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    statusText,
                    style: TextStyle(
                      color: exam.isPast ? Colors.red : Colors.green.shade700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.calendar_today, size: 18),
                  const SizedBox(width: 6),
                  Text(exam.formattedDate),
                  const SizedBox(width: 20),
                  const Icon(Icons.access_time, size: 18),
                  const SizedBox(width: 6),
                  Text(exam.formattedTime),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.meeting_room, size: 18),
                  const SizedBox(width: 6),
                  Expanded(child: Text(exam.formattedRooms)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
