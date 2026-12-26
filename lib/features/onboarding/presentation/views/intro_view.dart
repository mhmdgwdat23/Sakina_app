import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_button.dart';
import 'package:sakina/features/onboarding/presentation/views/welcome_view.dart';

class IntroView extends StatelessWidget {
  const IntroView({super.key});
  static String id = "/intro";

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          textDirection: TextDirection.rtl,
          children: [
            SizedBox(
              height: 269,
              width: double.maxFinite,
              child: Image(
                image: AssetImage('assets/onBoard/Intro/fanous.png'),
                fit: BoxFit.fill,
              ),
            ),
            Spacer(),
            SizedBox(
              height: 96,
              width: 96,
              child: Image(
                image: AssetImage('assets/onBoard/Intro/logo.png'),
                fit: BoxFit.fill,
              ),
            ),
            const SizedBox(height: 20),
            Text('سكينة', style: Theme.of(context).textTheme.titleLarge),

            const SizedBox(height: 15),
            Text(
              "رفيقك اليومى للصلاه والذكر والدعاء ",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleSmall,
            ),

            Spacer(),

            Stack(
              children: [
                SizedBox(
                  height: 270,
                  width: double.maxFinite,
                  child: Image(
                    image: AssetImage('assets/onBoard/Intro/mosque.png'),
                  ),
                ),

                Positioned(
                  bottom: 90,
                  left: 86.5,
                  child: Text(
                    '﴾أَلَا بِذِكْرِ اللَّهِ تطْمَئِنُّ الْقُلُوبُ﴿',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                Positioned(
                  bottom: 24,
                  left: 148.5,
                  child: CustomButton(
                    textStyle: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    text: '<--- إبدأ',
                    buttonSize: Size(92, 46),
                    onPressed: () {
                      Navigator.of(context).popAndPushNamed(WelcomeView.id);
                    },
                    color: Color(0xff1B201C),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
