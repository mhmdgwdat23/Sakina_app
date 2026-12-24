import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sakina/app.dart';
import 'package:sakina/features/Location/Data/location_repo_impl.dart';
import 'package:sakina/features/Location/presentation/locationCubit/location_cubit.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => LocationCubit(locationRepo: LocationRepoImpl()),
      child: const Sakina(),
    ),
  );
}
