import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_button.dart';
import 'package:sakina/features/Location/presentation/locationCubit/location_cubit.dart';
import 'package:sakina/features/Location/presentation/locationCubit/location_cubit_states.dart';

Future<void> showCustomDialogOfLocation(BuildContext context) {
  context.read<LocationCubit>().requestLocationPermission();
  return showDialog(
    context: context,
    builder: (context) {
      return BlocBuilder<LocationCubit, LocationStatus>(
        builder: (context, state) {
          if (state == LocationStatus.closed) {
            return Card(child: Text("Location Services is closed"));
          }
          if (state == LocationStatus.loading) {
            return CircularProgressIndicator();
          }
          if (state == LocationStatus.permissionDenied) {
            return Dialog(
              child: Column(
                children: [
                  Text(
                    "تم رفض الوصول الى الموقع قم باعطاء الصلاحيه من الاعدادات",
                  ),
                  CustomButton(
                    text: "الذهاب الى الاعدادات",
                    buttonSize: Size(.maxFinite, 80),
                    onPressed: () async {
                      context.read<LocationCubit>().openAppSettings();
                    },
                    color: Colors.blue,
                    textStyle: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ],
              ),
            );
          } else {
            print(context.read<LocationCubit>().getCurrentLocation());
          }
          return SizedBox();
        },
      );
    },
  );
}
