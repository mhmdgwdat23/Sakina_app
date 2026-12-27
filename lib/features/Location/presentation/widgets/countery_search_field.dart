import 'package:material_ui/material_ui.dart';

class SearchCountryField extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: TextField(
        keyboardType: .name,
        textDirection: .rtl,
        textAlign: .start,
        textAlignVertical: .top,
        textInputAction: .search,
        cursorHeight: 16,
        decoration: InputDecoration(
          hintMaxLines: 2,

          contentPadding: .symmetric(vertical: 5),
          hintText: "ابحث عن مدينتك...",
          hintTextDirection: .rtl,
          hintStyle: Theme.of(context).textTheme.titleSmall,
          suffixIcon: Icon(Icons.search_outlined, size: 18),
          border: OutlineInputBorder(),
          enabledBorder: OutlineInputBorder(
            //gapPadding: 1,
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
