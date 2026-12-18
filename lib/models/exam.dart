class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> rooms;

  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  // An exam is past if its date and time are before the current moment.
  bool get isPast => dateTime.isBefore(DateTime.now());

  // Date as text, for example "05.11.2026".
  String get formattedDate {
    final day = dateTime.day.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    return '$day.$month.${dateTime.year}';
  }

  // Time as text, for example "09:00".
  String get formattedTime {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  // Rooms as one text, for example "Лаб 2, Лаб 3".
  String get formattedRooms => rooms.join(', ');
}
