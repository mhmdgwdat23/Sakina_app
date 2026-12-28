import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
//import 'package:sakina/core/const/widgets/custom_container.dart';
import 'package:sakina/features/home/Presentaion/cubit/calendar_cubit.dart';
// import 'package:sakina/features/home/Presentaion/widgets/calendar_date_widget.dart';
import 'package:sakina/features/home/Presentaion/widgets/calender_of_day.dart';
import 'package:sakina/features/home/Presentaion/widgets/custom_app_bar.dart';
import 'package:sakina/features/home/Presentaion/widgets/next_prayer_container.dart';

//import 'package:sakina/features/home/Presentaion/widgets/prayer_container_content.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  static final String id = "/home";

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    context.read<CalendarCubit>().loadCalendarDate();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Flexible(child: CustomHomeAppBar()),
            const SizedBox(height: 7),

            const Flexible(child: CalenderofDay()),
            const SizedBox(height: 20),
            const NextPrayerContainer(),
          ],
        ),
      ),
    );
  }
}
