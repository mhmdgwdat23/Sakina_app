import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/widgets/custom_button.dart';
import 'package:sakina/core/widgets/custom_container.dart';

class CustomWelcomeAppBar extends StatelessWidget {
  const CustomWelcomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomButton(
          text: 'تخطي',
          onPressed: () {},
          color: Colors.transparent,
          buttonSize: Size(50, 30),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          spacing: 7,
          children: [
            CustomContainer(
              height: 8,
              width: 8,
              backcolor: Color(0XFF323A33),
              radius: 8,
            ),
            CustomContainer(
              height: 8,
              width: 24,
              radius: 8,
              backcolor: Color(0XFF9BB8A0),
            ),
          ],
        ),
      ],
    );
  }
}
