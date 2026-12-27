import 'package:material_ui/material_ui.dart';

class AppTheme {
  static ThemeData theme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xff121A15),
    textTheme: TextTheme(
      //quran
      headlineMedium: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontFamily: "Amiri",
        fontWeight: .bold,
      ),
      headlineLarge: TextStyle(
        color: Colors.white,
        fontSize: 36,
        fontFamily: "IBMARABIC",
        fontWeight: .bold,
      ),
      bodyLarge: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontFamily: "IBMARABIC",
      ),
      bodyMedium: TextStyle(
        color: Colors.white,
        fontSize: 17,
        fontWeight: .bold,
        fontFamily: "IBMARABIC",
      ),
      bodySmall: TextStyle(
        color: Color(0xff9BB8A0),
        fontSize: 15,
        fontWeight: .bold,
        fontFamily: "IBMARABIC",
      ),
      titleLarge: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: .w500,
        fontFamily: "IBMARABIC",
      ),
      titleSmall: TextStyle(
        color: Color(0xffB4B9B2),
        fontSize: 14,
        fontFamily: "IBMARABIC",
      ),
      //buttom
      displayMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontFamily: "IBMARABIC",
      ),

      displaySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontFamily: "IBMARABIC",
      ),
    ),
  );
}
