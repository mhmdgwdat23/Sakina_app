import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_button.dart';
import 'package:sakina/features/Location/presentation/helper/show_custom_dialog.dart';
import 'package:sakina/features/home/Presentaion/Views/home_view.dart';
import 'package:sakina/features/onboarding/Domain/get_suggested_list.dart';
import 'package:sakina/features/Location/presentation/widgets/bar_location_view.dart';
import 'package:sakina/features/Location/presentation/widgets/countery_search_field.dart';
import 'package:sakina/features/Location/presentation/widgets/locatin_detect_card.dart';
import 'package:sakina/features/Location/presentation/widgets/suggested_city_container.dart';

class LocationView extends StatelessWidget {
  const LocationView({super.key});
  static String id = "/location";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: .start,
          textDirection: .rtl,
          children: [
            const CustomLocationBar(),
            const SizedBox(height: 8),
            Text(
              "تحديد موقعك",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xffffffff),
              ),
            ),
            const SizedBox(height: 9),
            Text(
              "نستخدم موقعك لحساب مواقيت الصلاة واتجاه القبلة بدقة في مدينتك.",
              textDirection: TextDirection.rtl,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 20),
            LocationDetectCard(
              onpressed: () {
                showCustomDialogOfLocation(context);
              },
            ),
            const SizedBox(height: 20),
            const SearchCountryField(),
            const SizedBox(height: 12),
            SuggestedCountryContainer(
              suggestedList: GetSuggestedList.getCityList(),
            ),
            SizedBox(height: 80),
            CustomButton(
              text: " 😎 اعتماد الموقع والدخول",
              buttonSize: Size(.maxFinite, 66),
              onPressed: () {
                Navigator.of(context).pushNamed(HomeView.id);
              },
              color: Color(0xff2D4232),
              textStyle: TextStyle(fontSize: 15, color: Color(0xffffffff)),
            ),
          ],
        ),
      ),
    );
  }
}
