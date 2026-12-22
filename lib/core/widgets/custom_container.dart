import 'package:material_ui/material_ui.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    this.height = 0,
    this.width = 0,
    this.backcolor = Colors.transparent,
    this.child = const Text(''),
    this.radius = 0,
    this.margin = EdgeInsets.zero,
    this.padding = EdgeInsets.zero,
  });
  final double height;
  final EdgeInsets margin;
  final EdgeInsets padding;
  final double width;
  final double radius;
  final Color backcolor;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: backcolor,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child,
    );
  }
}
