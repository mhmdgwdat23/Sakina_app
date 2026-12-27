import '../entities/calendar_entity.dart';
import '../repositories/calendar_repository.dart';

class GetCalendarDate {
  final CalendarRepository repository;

  GetCalendarDate({required this.repository});

  Future<CalendarEntity> call() async {
    return await repository.getCalendarDate();
  }
}
