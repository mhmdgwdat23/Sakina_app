import 'package:material_ui/material_ui.dart';

class CustomCardLisTile extends StatelessWidget {
  const CustomCardLisTile({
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
    return Card(
      //borderOnForeground: false,
      margin: .symmetric(vertical: 7),
      elevation: 5,
      color: Color(0xff1B201C),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: ListTile(
          title: Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 8),
            child: Text(
              title,
              textDirection: TextDirection.rtl,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          subtitle: Text(
            subTitle,
            textDirection: TextDirection.rtl,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          trailing: SizedBox(height: 44, width: 44, child: trailingChild),
        ),
      ),
    );
  }
}
