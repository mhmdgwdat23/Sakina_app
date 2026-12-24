import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';

class CustomLocationBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Row(
          children: [
            CustomContainer(
              height: 8,
              width: 24,
              radius: 8,
              backcolor: Color(0XFF9BB8A0),
            ),
            SizedBox(width: 5),
            CustomContainer(
              height: 8,
              width: 8,
              backcolor: Color(0XFF323A33),
              radius: 8,
            ),
          ],
        ),
        Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(9),
            border: Border.all(color: Color(0xff323A33)),
            borderRadius: .circular(9999),
          ),
          child: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.arrow_forward),
          ),
        ),
      ],
    );
  }
}
