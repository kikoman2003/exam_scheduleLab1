import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:exam_schedule/data/exams.dart';
import 'package:exam_schedule/main.dart';
import 'package:exam_schedule/models/exam.dart';
import 'package:exam_schedule/screens/exam_detail_screen.dart';

void main() {
  test('There are at least 10 exams', () {
    expect(exams.length, greaterThanOrEqualTo(10));
  });

  testWidgets('List screen shows the title and the exam count badge', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ExamScheduleApp());

    expect(find.text('Распоред за испити - $indexNumber'), findsOneWidget);
    expect(find.text('Вкупно испити: ${exams.length}'), findsOneWidget);
  });

  testWidgets('Tapping a card opens the detail screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ExamScheduleApp());

    await tester.tap(find.byType(Card).first);
    await tester.pumpAndSettle();

    expect(find.text('Детали за испитот'), findsOneWidget);
  });

  testWidgets('Past exam shows "Испитот е поминат"', (
    WidgetTester tester,
  ) async {
    final pastExam = Exam(
      subjectName: 'Тест предмет',
      dateTime: DateTime.now().subtract(const Duration(days: 3)),
      rooms: ['Лаб 1'],
    );

    await tester.pumpWidget(
      MaterialApp(home: ExamDetailScreen(exam: pastExam)),
    );

    expect(find.text('Испитот е поминат'), findsOneWidget);
  });

  testWidgets('Upcoming exam shows days and hours remaining', (
    WidgetTester tester,
  ) async {
    // 2 days and 5 hours from now, plus a minute so rounding down still
    // gives 5 hours.
    final futureExam = Exam(
      subjectName: 'Тест предмет',
      dateTime: DateTime.now().add(
        const Duration(days: 2, hours: 5, minutes: 1),
      ),
      rooms: ['Лаб 1'],
    );

    await tester.pumpWidget(
      MaterialApp(home: ExamDetailScreen(exam: futureExam)),
    );

    expect(find.text('2 дена, 5 часа'), findsOneWidget);
  });
}
