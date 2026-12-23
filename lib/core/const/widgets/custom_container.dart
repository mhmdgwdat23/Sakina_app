import 'package:material_ui/material_ui.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    this.height,
    this.width,
    this.backcolor,
    this.child,
    this.radius = 0,
    this.margin,
    this.padding,
    this.bordercolor = const Color(0xFF000000),
  });
  final double? height;
  final EdgeInsets? margin;
  final EdgeInsets? padding;
  final double? width;
  final double radius;
  final Color? backcolor;
  final Color bordercolor;
  final Widget? child;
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
        border: Border.all(color: bordercolor),
      ),
      child: child,
    );
  }
}
