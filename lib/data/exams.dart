import '../models/exam.dart';

// Hardcoded list of exams. They are not in order here on purpose;
// the list screen sorts them by date.
final List<Exam> exams = [
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 18, 9, 0),
    rooms: ['Лаб 2', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Дискретна математика',
    dateTime: DateTime(2026, 11, 9, 10, 0),
    rooms: ['АМФ ФИНКИ'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2027, 1, 22, 12, 0),
    rooms: ['Б 2.2', 'Б 3.2'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2026, 11, 20, 8, 0),
    rooms: ['Лаб 138'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи',
    dateTime: DateTime(2027, 2, 3, 14, 0),
    rooms: ['Лаб 215', 'Лаб 200аб'],
  ),
  Exam(
    subjectName: 'Алгоритми и податочни структури',
    dateTime: DateTime(2026, 12, 2, 9, 30),
    rooms: ['АМФ ФИНКИ', 'Б 1'],
  ),
  Exam(
    subjectName: 'Објектно-ориентирано програмирање',
    dateTime: DateTime(2027, 1, 13, 10, 0),
    rooms: ['Лаб 2'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 2, 10, 11, 0),
    rooms: ['Б 3.2'],
  ),
  Exam(
    subjectName: 'Компјутерска архитектура',
    dateTime: DateTime(2026, 11, 27, 13, 0),
    rooms: ['Б 2.2'],
  ),
  Exam(
    subjectName: 'Развој на мобилни апликации',
    dateTime: DateTime(2027, 1, 27, 15, 0),
    rooms: ['Лаб 3', 'Лаб 138'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2026, 12, 5, 12, 0),
    rooms: ['АМФ ФИНКИ'],
  ),
  Exam(
    subjectName: 'Информациска безбедност',
    dateTime: DateTime(2027, 2, 16, 9, 0),
    rooms: ['Лаб 215'],
  ),
];
