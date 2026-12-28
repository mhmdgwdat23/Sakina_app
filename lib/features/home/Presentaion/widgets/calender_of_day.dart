import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';
import 'package:sakina/features/home/Presentaion/widgets/calendar_date_widget.dart';

class CalenderofDay extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      width: .maxFinite,
      height: 42,
      bordercolor: Color(0xff323A33),
      backcolor: Color(0xff1B201C),
      radius: 20,
      child: CalendarDateWidget(),
    );
  }
}
