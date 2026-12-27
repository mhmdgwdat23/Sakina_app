class CalendarEntity {
  final DateTime gregorianDate;

  final int hijriDay;
  final int hijriMonth;
  final int hijriYear;

  const CalendarEntity({
    required this.gregorianDate,
    required this.hijriDay,
    required this.hijriMonth,
    required this.hijriYear,
  });
}
