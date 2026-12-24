import 'package:material_ui/material_ui.dart';

class SearchCountryField extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      textAlign: .right,
      decoration: InputDecoration(
        hoverColor: Color(0xff323A33),
        suffixIcon: Icon(Icons.search_outlined, size: 20),
        hintStyle: TextStyle(
          color: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(100),
          fontSize: 13,
        ),
        hintText: "ابحث عن مدينتك",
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
    );
  }
}
