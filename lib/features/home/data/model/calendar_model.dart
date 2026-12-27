import 'package:hijri/hijri_calendar.dart';
import 'package:sakina/features/home/Domain/entities/calendar_entity.dart';

///mport '../../Presentaion/domain/entities/calendar_entity.dart';

class CalendarModel extends CalendarEntity {
  const CalendarModel({
    required super.gregorianDate,
    required super.hijriDay,
    required super.hijriMonth,
    required super.hijriYear,
  });

  factory CalendarModel.fromGregorian(DateTime date) {
    final hijriDate = HijriCalendar.fromDate(date);

    return CalendarModel(
      gregorianDate: DateTime(date.year, date.month, date.day),
      hijriDay: hijriDate.hDay,
      hijriMonth: hijriDate.hMonth,
      hijriYear: hijriDate.hYear,
    );
  }
}
