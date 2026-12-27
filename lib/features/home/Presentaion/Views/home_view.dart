import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';
import 'package:sakina/features/home/Presentaion/cubit/calendar_cubit.dart';
import 'package:sakina/features/home/Presentaion/widgets/calendar_date_widget.dart';
import 'package:sakina/features/home/Presentaion/widgets/custom_app_bar.dart';
import 'package:sakina/features/home/Presentaion/widgets/prayer_container_content.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  static final String id = "/home";

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    context.read<CalendarCubit>().getCalendarDate();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Flexible(child: CustomHomeAppBar()),
          CustomContainer(
            width: .maxFinite,
            height: 42,
            bordercolor: Color(0xff323A33),
            backcolor: Color(0xff1B201C),
            radius: 20,
            child: CalendarDateWidget(),
          ),

          Expanded(child: PrayerTimeContainer()),
        ],
      ),
    );
  }
}

class PrayerTimeContainer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      width: .maxFinite,
      height: 210,
      backcolor: Color(0xff526B57),
      radius: 28,
      padding: EdgeInsets.all(22),
      margin: .all(22),
      child: PrayerTimeContainerContent(),
    );
  }
}
