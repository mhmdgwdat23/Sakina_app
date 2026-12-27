import 'package:sakina/features/home/data/model/calendar_model.dart';

class CalendarLocalDataSource {
  CalendarModel getCalendarDate() {
    final now = DateTime.now();

    return CalendarModel.fromGregorian(now);
  }
}
