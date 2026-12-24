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
        title: Text("تحديد تلقائى", textAlign: .right),
        subtitle: Text(
          "استخدام GPS للجهاز",
          textAlign: .right,
          style: TextStyle(
            fontSize: 10,
            color: Theme.of(context).textTheme.titleSmall!.color,
          ),
        ),
        leading: CustomButton(
          textStyle: TextStyle(
            fontSize: 10,
            color: Colors.white,
            //fontWeight: FontWeight.bold,
          ),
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
