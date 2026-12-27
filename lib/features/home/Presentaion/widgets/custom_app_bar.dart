//import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

//import 'package:sakina/features/Location/presentation/locationCubit/location_cubit.dart';

class CustomHomeAppBar extends StatelessWidget {
  const new({super.key});
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        margin: EdgeInsets.only(top: 17, left: 5),
        height: 44,
        width: 44,
        decoration: BoxDecoration(
          color: Color(0xff1C2620),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Icon(Icons.settings_outlined, color: Colors.white),
      ),
      title: Text(
        "سكينة",
        textDirection: .rtl,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      subtitle: Text(
        "طمأنينة لقلبك كل يوم",
        textDirection: .rtl,
        style: Theme.of(context).textTheme.titleSmall,
      ),
      trailing: SizedBox(
        height: 44,
        width: 44,
        child: Image.asset("assets/onBoard/Intro/logo.png", fit: BoxFit.fill),
      ),
    );
  }
}
