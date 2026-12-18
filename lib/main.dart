import 'package:flutter/material.dart';

import 'screens/exam_list_screen.dart';

// Change this to your own index number.
const String indexNumber = '221205';

void main() {
  runApp(const ExamScheduleApp());
}

class ExamScheduleApp extends StatelessWidget {
  const ExamScheduleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const ExamListScreen(indexNumber: indexNumber),
    );
  }
}
