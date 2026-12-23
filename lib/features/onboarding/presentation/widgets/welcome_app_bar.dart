import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_button.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';
import 'package:sakina/features/home/Presentaion/Views/home_view.dart';

class CustomWelcomeAppBar extends StatelessWidget {
  const CustomWelcomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomButton(
          textStyle: TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          text: 'تخطي',
          onPressed: () {
            showAboutDialog(
              context: (context),
              applicationIcon: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).popAndPushNamed(HomeView.id);
                },
                icon: Icon(Icons.check),
              ),
            );
          },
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
