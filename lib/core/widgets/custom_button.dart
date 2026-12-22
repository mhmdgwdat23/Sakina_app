import 'package:material_ui/material_ui.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.text,
    required this.buttonSize,
    required this.onPressed,
    super.key,
    required this.color,
  });
  final String text;
  final Size buttonSize;
  final VoidCallback? onPressed;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: buttonSize,
        elevation: 35,
        backgroundColor: Color(0xff1B201C),
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Color(0xff9BB8A0), width: 1),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: () {
        // Navigate to the next screen
      },
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
