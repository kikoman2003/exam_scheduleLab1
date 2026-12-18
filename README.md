# Распоред за испити

A Flutter app that shows a student's exam schedule. Made for a university assignment.

## Features

- List of 12 exams, sorted by date
- Each card shows the subject, date, time and rooms, with icons
- Past exams are grey, upcoming exams are light blue
- A badge at the bottom shows the total number of exams
- Tapping a card opens a detail screen with the time remaining
  ("X дена, Y часа"), or "Испитот е поминат" for past exams

## Project structure

```
lib/
  main.dart                      App entry point
  models/exam.dart               Exam class
  data/exams.dart                Hardcoded list of exams
  screens/exam_list_screen.dart  Home screen with the list
  screens/exam_detail_screen.dart  Details for one exam
  widgets/exam_card.dart         Card for one exam
  widgets/exam_count_badge.dart  Total exams badge
test/widget_test.dart            Tests
```

## Running

```
flutter pub get
flutter run
```

Run the tests with `flutter test`.

## Screenshots

### Exam list (past exams in grey, upcoming in blue)

![Exam list - past exams](screenshots/exam_list.png)
![Exam list - upcoming exams](screenshots/exam_list_upcoming.png)

### Past exam details

![Past exam](screenshots/past_exam.png)

### Upcoming exam details

![Upcoming exam](screenshots/upcoming_exam.png)
