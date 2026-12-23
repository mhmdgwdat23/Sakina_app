import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_button.dart';
import 'package:sakina/features/onboarding/presentation/views/welcome_view.dart';

class IntroView extends StatelessWidget {
  const IntroView({super.key});
  static String id = "/intro";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        textDirection: TextDirection.rtl,
        children: [
          SizedBox(
            width: double.maxFinite,
            child: Image(
              image: AssetImage('assets/onBoard/Intro/fanous.png'),
              fit: BoxFit.fill,
            ),
          ),
          Spacer(),
          SizedBox(
            child: Image(
              image: AssetImage('assets/onBoard/Intro/logo.png'),
              fit: BoxFit.fill,
            ),
          ),
          const SizedBox(height: 17),
          Text(
            'سكينة',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            "رفيقك اليومى للصلاه والذكر والدعاء ",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Color(0xffB4B9B2)),
          ),
          Spacer(),

          Stack(
            children: [
              SizedBox(
                // height: 270,
                width: double.maxFinite,
                child: Image(
                  image: AssetImage('assets/onBoard/Intro/mosque.png'),
                ),
              ),

              Positioned(
                bottom: 95,
                left: 60,
                child: Text(
                  '﴾أَلَا بِذِكْرِ اللَّهِ تطْمَئِنُّ الْقُلُوبُ﴿',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
              ),
              Positioned(
                bottom: 25,
                left: 150,
                child: CustomButton(
                  textStyle: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  text: '<--- إبدأ',
                  buttonSize: Size(120, 60),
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
    );
  }
}
