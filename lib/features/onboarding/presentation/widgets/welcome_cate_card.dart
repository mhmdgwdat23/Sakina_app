import 'package:material_ui/material_ui.dart';

class CustomWelcomeCard extends StatelessWidget {
  const CustomWelcomeCard({
    super.key,
    required this.title,
    required this.subTitle,
    required this.trailingChild,
  });
  final String title;
  final String subTitle;
  final Widget trailingChild;
  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Card(
        //borderOnForeground: false,
        margin: .symmetric(vertical: 7),
        elevation: 8,
        color: Color(0xff1B201C),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: ListTile(
            title: Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 10),
              child: Text(
                title,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff9BB8A0),
                ),
              ),
            ),
            subtitle: Text(
              subTitle,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontSize: 12,
                //fontWeight: FontWeight.bold,
                color: Color(0xffB4B9B2),
              ),
            ),
            trailing: SizedBox(height: 44, width: 44, child: trailingChild),
          ),
        ),
      ),
    );
  }
}
