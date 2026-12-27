import '../entities/calendar_entity.dart';

abstract class CalendarRepository {
  Future<CalendarEntity> getCalendarDate();
}
