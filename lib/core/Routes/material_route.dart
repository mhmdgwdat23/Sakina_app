import 'package:material_ui/material_ui.dart';
import 'package:sakina/features/home/Presentaion/Views/home_view.dart';
import 'package:sakina/features/onboarding/presentation/views/intro_view.dart';
import 'package:sakina/features/onboarding/presentation/views/location_view.dart';
import 'package:sakina/features/onboarding/presentation/views/welcome_view.dart';

Map<String, Widget Function(BuildContext context)> routes = {
  IntroView.id: (context) => IntroView(),
  LocationView.id: (context) => LocationView(),
  WelcomeView.id: (context) => WelcomeView(),
  HomeView.id: (context) => HomeView(),
};
