import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_button.dart';
import 'package:sakina/features/Location/presentation/views/location_view.dart';
import 'package:sakina/features/onboarding/presentation/widgets/welcome_app_bar.dart';
import 'package:sakina/features/onboarding/presentation/widgets/welcome_cate_card.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});
  static String id = "/welcome";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            textDirection: TextDirection.rtl,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomWelcomeAppBar(),
              const SizedBox(height: 15),
              Text(
                "أهلا بك في تطبيق سكينة",
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 9),
              Text(
                "مساحة هادئة تجمعك بصلاتك وأذكارك اليومية",
                textDirection: TextDirection.rtl,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Text(
                "صٌمّم التطبيق ليكون رفيقاً روحانياً بسيطاً بعيداً عن التشتيت، يعينك على الطمأنينة والذكر في كل وقت",
                textDirection: TextDirection.rtl,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 20),
              CustomCardLisTile(
                title: "مواقيت الصلاة والأذان",
                subTitle: "توقيت دقيق حسب موقعك مع عدّاد هادئ للصلاة القادمة وتنبيهات لطيفة",
                trailingChild: Image.asset('assets/onBoard/welcome/time.png'),
              ),
              CustomCardLisTile(
                title: " الأذكار والأدعية القرآنية",
                subTitle: "أذكار الصباح والمساء وبعد الصلاة مع مسبحة رقمية وجوامع الدعاء.",
                trailingChild: Image.asset('assets/onBoard/welcome/zikr.png'),
              ),
              CustomCardLisTile(
                title: "القبلة وتذكير الصلوات",
                subTitle: " بوصلة دقيقة لاتجاه الكعبة المشرفة وتذكيرات لطيفة للصلاة على النبي ﷺ.",
                trailingChild: Image.asset('assets/onBoard/welcome/kibla.png'),
              ),
              SizedBox(height: 55),
              CustomButton(
                textStyle: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                text: "<--   متابعه لتحديد موقعك",
                buttonSize: Size(.maxFinite, 54),
                onPressed: () {
                  Navigator.of(context).pushNamed(LocationView.id);
                },
                color: Color(0xff2D4232),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
