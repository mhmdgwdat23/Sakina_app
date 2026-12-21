import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/widgets/custom_container.dart';
import 'package:sakina/features/home/Presentaion/widgets/custom_app_bar.dart';
import 'package:sakina/features/home/Presentaion/widgets/prayer_container_content.dart';

// import 'package:sakina/features/prayer/Domain/prayer_entities.dart';
// import 'package:sakina/features/prayer/Presentaion/widgets/custom_prayer_list_tile.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: const [CustomAppBar(), PrayerTimeContainer()]),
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
