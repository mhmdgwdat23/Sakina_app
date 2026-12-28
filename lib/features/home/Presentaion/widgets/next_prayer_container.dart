import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';
import 'package:sakina/features/home/Presentaion/widgets/prayer_container_content.dart';

class NextPrayerContainer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      width: .maxFinite,
      height: 195,
      backcolor: Color(0xff2D4232),
      radius: 28,
      padding: EdgeInsets.all(20),
      // margin: .all(22),
      image: DecorationImage(
        opacity: 30,
        alignment: .topRight,
        //fit: .fill,
        image: AssetImage("assets/onBoard/Intro/mosque.png"),
      ),
      child: PrayerTimeContainerContent(),
    );
  }
}
