import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';

class PrayerTimeContainerContent extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(
              "Next Prayer",
              style: TextStyle(color: Color(0xffC6A66B), fontSize: 14),
            ),
            Text("التاريخ الهجرى"),
          ],
        ),
        SizedBox(height: 14),
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(
              "Fajr",
              style: TextStyle(color: Color(0xffFFFDF7), fontSize: 34),
            ),
            Text(
              "الفجر",
              style: TextStyle(color: Color(0xffC6A66B), fontSize: 30),
            ),
          ],
        ),
        Text(
          "5:00 Am",
          style: TextStyle(color: Color(0xffFFFDF7), fontSize: 16),
        ),
        SizedBox(height: 14),

        CustomContainer(
          height: 6,
          width: .maxFinite,
          backcolor: Color(0xffC6A66B),
          radius: 0,
          child: Text(""),
        ),
        SizedBox(height: 14),
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [Text("last prayer"), Text("in 2h 5m")],
        ),
      ],
    );
  }
}
