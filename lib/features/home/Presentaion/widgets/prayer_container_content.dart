import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_button.dart';
// import 'package:sakina/core/const/widgets/custom_container.dart';
import 'package:sakina/features/home/Presentaion/widgets/prayer_count_down.dart';

class PrayerTimeContainerContent extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      textDirection: .rtl,
      crossAxisAlignment: .start,
      children: [
        Text("الصلاة القادمة", style: Theme.of(context).textTheme.bodySmall),
        SizedBox(height: 4),

        Row(
          //mainAxisSize: .min,
          mainAxisAlignment: .spaceBetween,
          children: [
            Text("5:00 Am", style: Theme.of(context).textTheme.bodyMedium),

            Text(
              "صلاة "
              "الفجر",
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ],
        ),
        SizedBox(height: 29),
        Text(
          "الوقت المتبقى للاذان ",
          style: Theme.of(context).textTheme.bodySmall,
        ),
        SizedBox(height: 4),

        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            CustomButton(
              text: "<--- جدول اليوم",
              buttonSize: Size(107, 34),
              onPressed: () {},
              color: Color(0xff1B201C),
              textStyle: Theme.of(context).textTheme.displaySmall!,
            ),
            PrayerCountdown(
              nextPrayerTime: DateTime.now().add(Duration(hours: 5)),
            ),
          ],
        ),
      ],
    );
  }
}
