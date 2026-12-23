import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';
import 'package:sakina/features/onboarding/Data/location_countery_model.dart';

class SuggestedCountryContainer extends StatefulWidget {
  const new({super.key});

  @override
  State<SuggestedCountryContainer> createState() =>
      _SuggestedCountryContainerState();
}

class _SuggestedCountryContainerState extends State<SuggestedCountryContainer> {
  final List<CityLocatedModel> suggestedCity = [
    CityLocatedModel(
      cityName: "القاهرة",
      countryName: "جمهوريه مصر العربية",
      longtute: 0,
      latitute: 0,
    ),
    CityLocatedModel(
      cityName: "الرياض",
      countryName: "المملكه العربيه السعوديه",
      longtute: 0,
      latitute: 0,
    ),
    CityLocatedModel(
      cityName: "مكه المكرمه",
      countryName: "المملكه العربيه السعوديه",
      longtute: 0,
      latitute: 0,
    ),
    CityLocatedModel(
      cityName: "طنطا",
      countryName: "جمهوريه مصر العربية",
      longtute: 0,
      latitute: 0,
    ),
  ];
  int selectedindex = 0;

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      padding: EdgeInsets.symmetric(vertical: 8),
      radius: 16,
      backcolor: Color(0xff1B201C),
      bordercolor: Color(0xff2D4232),
      child: Column(
        children: [
          ...List.generate(
            suggestedCity.length,
            (index) => RadioGroup(
              groupValue: suggestedCity.length,
              onChanged: (value) {
                setState(() {
                  selectedindex = value!;
                });
              },
              child: Column(
                children: [
                  ListTile(
                    title: Text(
                      suggestedCity[index].cityName!,
                      textAlign: .right,
                    ),
                    subtitle: Text(
                      suggestedCity[index].countryName!,
                      textAlign: .right,
                      style: TextStyle(
                        fontSize: 10,
                        color: Theme.of(context).textTheme.titleSmall!.color,
                      ),
                    ),
                    leading: Radio(value: selectedindex, toggleable: true),
                  ),
                  (index != suggestedCity.length - 1)
                      ? Divider(height: 2, color: Color(0xff2D4232))
                      : SizedBox(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
