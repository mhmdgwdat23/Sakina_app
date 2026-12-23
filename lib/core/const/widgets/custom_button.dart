import 'package:material_ui/material_ui.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.text,
    required this.buttonSize,
    required this.onPressed,
    super.key,
    required this.color,
    required this.textStyle,
  });
  final String text;
  final TextStyle textStyle;
  final Size buttonSize;
  final VoidCallback? onPressed;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: buttonSize,
        elevation: 35,
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Color(0xff9BB8A0), width: 1),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: onPressed,
      child: Text(text, style: textStyle),
    );
  }
}
