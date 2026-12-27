import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakina/features/home/Domain/usecases/get_calendar_date.dart';

import 'calendar_state.dart';

class CalendarCubit extends Cubit<CalendarState> {
  final GetCalendarDate getCalendarDate;

  CalendarCubit({required this.getCalendarDate}) : super(CalendarInitial());

  Future<void> loadCalendarDate() async {
    emit(CalendarLoading());

    try {
      final result = await getCalendarDate();

      emit(CalendarLoaded(result));
    } catch (e) {
      emit(CalendarError('حدث خطأ أثناء جلب التاريخ'));
    }
  }
}
