import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_button.dart';
import 'package:sakina/core/const/widgets/custom_dialog.dart';
import 'package:sakina/features/Location/presentation/locationCubit/location_cubit.dart';
import 'package:sakina/features/Location/presentation/locationCubit/location_cubit_states.dart';
import 'package:sakina/features/home/Presentaion/Views/home_view.dart';

Future<void> showCustomDialogOfLocation(BuildContext context) async {
  context.read<LocationCubit>().requestLocationPermission();
  showDialog(
    context: context,
    builder: (context) {
      return BlocConsumer<LocationCubit, LocationStatus>(
        listener: (context, state) {
          if (state is LocationPermissionGrantedStatus) {
            print("\n granded \n");
            context.read<LocationCubit>().getCurrentLocation();
          }
          if (state is Locationdetails) {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            }
            Navigator.of(context)
                .pushNamedAndRemoveUntil(HomeView.id, (route) => false);
          }
        },
        builder: (context, state) {
          if (state is LocationClosedStatus) {
            return SizedBox(
              height: 100,
              child: CustomAllertDialog(
                applicationName: "تنبيه",
                applicationtitle: "خدمه تحديد الموقع مغلقه قم بتفعيلها",
                applicationButtonAllowedName: "فتح الاعدادات",
                applicationButtonAllowedOnPressed: () {
                  context.read<LocationCubit>().openLocationSettings();
                },
                applicationButtonrejectedOnPressed: () {
                  Navigator.of(context).pop();
                },
                applicationtButtonrejectedName: "اغلاق",
              ),
            );
          }
          if (state is LocationloadingStatus) {
            return Dialog(
              alignment: .topCenter,
              child: SizedBox(
                height: 50,
                width: 50,
                child: CircularProgressIndicator(padding: .all(20)),
              ),
            );
          }
          if (state is LocationPermissionDenyedStatus) {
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
                      await context
                          .read<LocationCubit>()
                          .openLocationSettings();
                    },
                    color: Colors.blue,
                    textStyle: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ],
              ),
            );
          }
          if (state is LocationErrorStatus) {
            return SizedBox(
              height: 100,
              width: .maxFinite,
              child: Dialog(alignment: .topCenter, child: Text(state.error)),
            );
          }

          return Container();
        },
      );
    },
  );
}
