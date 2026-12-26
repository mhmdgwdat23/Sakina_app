import 'package:material_ui/material_ui.dart';

class SearchCountryField extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: TextField(
        textDirection: .rtl,
        decoration: InputDecoration(
          hoverColor: Color(0xff323A33),
          suffixIcon: Icon(Icons.search_outlined, size: 18),
          hintStyle: TextStyle(fontFamily: "IBMARABIC", fontSize: 5),
          hint: Text("ابحث عن مدينتك", textAlign: .right),
          hintTextDirection: .rtl,
          border: OutlineInputBorder(),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Color(0xff323A33)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Color(0xff323A33)),
          ),
        ),
      ),
    );
  }
}
