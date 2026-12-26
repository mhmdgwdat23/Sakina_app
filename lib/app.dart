import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/Routes/material_route.dart';
import 'package:sakina/features/onboarding/presentation/views/intro_view.dart';

// import 'package:sakina/features/home/Presentaion/Views/home_view.dart';
// import 'package:sakina/features/onboarding/presentation/views/onboarding_view.dart';
//import 'package:sakina/features/onboarding/presentation/views/welcome_view.dart';

class Sakina extends StatelessWidget {
  const Sakina({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: routes,
        initialRoute: IntroView.id,
        title: 'Sakina',
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xff121A15),
          textTheme: TextTheme(
            //quran
            headlineMedium: GoogleFonts.amiri(
              color: Colors.white,
              fontSize: 22,
            ),
            bodyLarge: GoogleFonts.ibmPlexSansArabic(
              color: Colors.white,
              fontSize: 24,
            ),
            bodyMedium: GoogleFonts.ibmPlexSansArabic(
              color: Colors.white,
              fontSize: 17,
              fontWeight: .bold,
            ),
            bodySmall: GoogleFonts.ibmPlexSansArabic(
              color: Color(0xff9BB8A0),
              fontSize: 15,
              fontWeight: .bold,
            ),
            titleSmall: GoogleFonts.ibmPlexSansArabic(
              color: Color(0xffB4B9B2),
              fontSize: 14,
            ),
            //buttom
            displayMedium: GoogleFonts.ibmPlexSansArabic(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),

            displaySmall: GoogleFonts.ibmPlexSansArabic(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          //colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)
        ),
        //home: const WelcomeView(),
      ),
    );
  }
}
