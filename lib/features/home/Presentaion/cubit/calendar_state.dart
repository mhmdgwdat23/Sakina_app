import 'package:sakina/features/home/Domain/entities/calendar_entity.dart';

abstract class CalendarState {}

class CalendarInitial extends CalendarState {}

class CalendarLoading extends CalendarState {}

class CalendarLoaded extends CalendarState {
  final CalendarEntity calendar;

  CalendarLoaded(this.calendar);
}

class CalendarError extends CalendarState {
  final String message;

  CalendarError(this.message);
}
