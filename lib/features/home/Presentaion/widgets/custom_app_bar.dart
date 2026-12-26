import 'package:material_ui/material_ui.dart';

class CustomAppBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        crossAxisAlignment: .start,
        textDirection: .rtl,
        children: [
          Column(
            mainAxisSize: .min,
            children: [
              Text(
                "سكينه",
                style: TextStyle(fontSize: 35, color: Color(0xffC6A66B)),
              ),

              Row(
                mainAxisSize: .min,
                children: [
                  Text(
                    "القاهره / مصر ",
                    style: TextStyle(fontSize: 14, color: Color(0xff9AA394)),
                  ),

                  Icon(Icons.location_on_outlined),
                ],
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.only(top: 17, left: 5),
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: Color(0xff1C2620),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Icon(Icons.settings, color: Colors.white.withAlpha(170)),
          ),
        ],
      ),
    );
  }
}
