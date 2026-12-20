import 'package:material_ui/material_ui.dart';
import 'package:sakina/features/prayer/Presentaion/Views/home_view.dart';

class Sakina extends StatelessWidget {
  const Sakina({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sakina',
      theme: ThemeData(
        brightness: Brightness.dark,
        //colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)
      ),
      home: const HomeView(),
    );
  }
}