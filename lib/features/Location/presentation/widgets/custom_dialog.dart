import 'package:material_ui/material_ui.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        //height: 170,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            textDirection: .rtl,
            children: [
              Text("تحديد الموقع", style: TextStyle(fontSize: 20)),
              SizedBox(height: 10),

              Text(
                "التطبيق محتاج إذن الوصول للموقع عشان نحدد مكانك. هل تسمح؟",
                textDirection: .rtl,
                style: TextStyle(fontSize: 15),
              ),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  IconButton(onPressed: () {}, icon: Text("سماح")),
                  SizedBox(width: 15),
                  IconButton(onPressed: () {}, icon: Text("رفض")),
                  Spacer(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
