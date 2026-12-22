import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/widgets/custom_button.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        textDirection: TextDirection.rtl,
        children: [
          SizedBox(
            width: double.maxFinite,
            child: Image(
              image: AssetImage('assets/Intro/fanous.png'),
              fit: BoxFit.fill,
            ),
          ),
          Spacer(),
          SizedBox(
            child: Image(
              image: AssetImage('assets/Intro/logo.png'),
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
                child: Image(image: AssetImage('assets/Intro/mosque.png')),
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
                  text: '<--- إبدأ',
                  buttonSize: Size(120, 60),
                  onPressed: () {
                    // Navigate to the next screen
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
