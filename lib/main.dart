import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sakina/app.dart';
import 'package:sakina/features/Location/Data/location_repo_impl.dart';
import 'package:sakina/features/Location/presentation/locationCubit/location_cubit.dart';
import 'package:sakina/features/home/Domain/usecases/get_calendar_date.dart';
import 'package:sakina/features/home/Presentaion/cubit/calendar_cubit.dart';
import 'package:sakina/features/home/data/datasource/calendar_local_data_source.dart';
import 'package:sakina/features/home/data/repositories/calendar_repository_impl.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => LocationCubit(locationRepo: LocationRepoImpl()),
        ),
        BlocProvider(
          create: (_) => CalendarCubit(
            getCalendarDate: GetCalendarDate(
              repository: CalendarRepositoryImpl(
                localDataSource: CalendarLocalDataSource(),
              ),
            ),
          ),
        ),
      ],

      child: const Sakina(),
    ),
  );
}
