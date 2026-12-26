import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_button.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';

class LocationDetectCard extends StatelessWidget {
  const new({super.key, required this.onpressed});
  final void Function() onpressed;
  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      padding: EdgeInsets.symmetric(vertical: 8),
      radius: 16,
      backcolor: Color(0xff1B201C),
      bordercolor: Color(0xff2D4232),
      child: ListTile(
        title: Text(
          "تحديد تلقائى",
          textAlign: .right,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        subtitle: Text(
          "استخدام GPS للجهاز",
          textAlign: .right,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        leading: CustomButton(
          textStyle: Theme.of(context).textTheme.displaySmall!,
          text: "تحديد",
          buttonSize: Size(62, 42),
          onPressed: onpressed,
          color: Color(0xff2D4232),
        ),
        trailing: Image.asset("assets/onBoard/location/Background.png"),
      ),
    );
  }
}
