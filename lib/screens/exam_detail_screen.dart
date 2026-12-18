import 'package:flutter/material.dart';

import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  // Returns "X дена, Y часа", or "Испитот е поминат" if the exam is over.
  String getTimeRemaining() {
    final Duration difference = exam.dateTime.difference(DateTime.now());

    if (difference.isNegative) {
      return 'Испитот е поминат';
    }

    final int days = difference.inDays;
    // Hours left after taking out the full days.
    final int hours = difference.inHours % 24;

    return '$days дена, $hours часа';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испитот'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.subjectName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Датум'),
              subtitle: Text(exam.formattedDate),
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Време'),
              subtitle: Text(exam.formattedTime),
            ),
            ListTile(
              leading: const Icon(Icons.meeting_room),
              title: const Text('Простории'),
              subtitle: Text(exam.formattedRooms),
            ),
            ListTile(
              leading: const Icon(Icons.hourglass_bottom),
              title: const Text('Преостанато време'),
              subtitle: Text(
                getTimeRemaining(),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: exam.isPast ? Colors.red : Colors.green.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
