import 'package:sakina/features/home/Domain/entities/calendar_entity.dart';
import 'package:sakina/features/home/Domain/repositories/calendar_repository.dart';
import 'package:sakina/features/home/data/datasource/calendar_local_data_source.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  final CalendarLocalDataSource localDataSource;

  CalendarRepositoryImpl({required this.localDataSource});

  @override
  Future<CalendarEntity> getCalendarDate() async {
    return localDataSource.getCalendarDate();
  }
}
