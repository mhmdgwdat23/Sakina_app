import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_button.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';
import 'package:sakina/core/const/widgets/custom_dialog.dart';
import 'package:sakina/features/home/Presentaion/Views/home_view.dart';

class CustomWelcomeAppBar extends StatelessWidget {
  const CustomWelcomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomButton(
          textStyle: Theme.of(context).textTheme.titleSmall!,
          text: 'تخطي',
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return CustomAllertDialog(
                  applicationName: "تنبيه",
                  applicationtitle: "هل تريد تخطى تحديد الموقع",
                  applicationButtonAllowedName: "نعم",
                  applicationButtonAllowedOnPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context)
                        .pushNamedAndRemoveUntil(HomeView.id, (_) => false);
                  },
                  applicationtButtonrejectedName: "لا",
                  applicationButtonrejectedOnPressed: () {
                    Navigator.of(context).pop();
                  },
                );
              },
            );
          },
          color: Colors.transparent,
          buttonSize: Size(52, 32),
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
