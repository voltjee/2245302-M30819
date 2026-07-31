// Date helpers.
String twoDigits(int value) => value.toString().padLeft(2, '0');

String formatDate(DateTime date) =>
    '${twoDigits(date.day)}/${twoDigits(date.month)}/${date.year}';

String formatTime(DateTime date) =>
    '${twoDigits(date.hour)}:${twoDigits(date.minute)}';

String formatDateTime(DateTime date) =>
    '${formatDate(date)} at ${formatTime(date)}';

String formatWeekday(DateTime date) {
  const days = <String>[
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  return days[date.weekday - 1];
}
