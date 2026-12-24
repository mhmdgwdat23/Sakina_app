import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';
import 'package:sakina/features/onboarding/Data/location_countery_model.dart';

class SuggestedCountryContainer extends StatefulWidget {
  const SuggestedCountryContainer({super.key, required this.suggestedList});
  final List<CityLocatedModel> suggestedList;
  @override
  State<SuggestedCountryContainer> createState() =>
      _SuggestedCountryContainerState();
}

class _SuggestedCountryContainerState extends State<SuggestedCountryContainer> {
  int? _selectedindex;
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    return RadioGroup<int>(
      groupValue: _selectedindex,
      onChanged: (value) {
        setState(() {
          _selectedindex = value;
        });
      },
      child: CustomContainer(
        //padding: EdgeInsets.symmetric(vertical: 8),
        radius: 16,
        //backcolor: Color(0xff1B201C),
        bordercolor: Color(0xff2D4232),
        child: Column(
          children: [
            ...List.generate(widget.suggestedList.length, (index) {
              isSelected = _selectedindex == index;
              return Column(
                children: [
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: .only(
                        topLeft: Radius.circular((index == 0) ? 16 : 0),
                        topRight: Radius.circular((index == 0) ? 16 : 0),
                        bottomLeft: Radius.circular(
                          (index == widget.suggestedList.length - 1) ? 16 : 0,
                        ),
                        bottomRight: Radius.circular(
                          (index == widget.suggestedList.length - 1) ? 16 : 0,
                        ),
                      ),
                    ),
                    tileColor: isSelected
                        ? Color(0xff2D4232)
                        : Colors.transparent,
                    title: Text(
                      widget.suggestedList[index].cityName!,
                      textAlign: .right,
                    ),
                    subtitle: Text(
                      widget.suggestedList[index].countryName!,
                      textAlign: .right,
                      style: TextStyle(
                        fontSize: 10,
                        color: Theme.of(context).textTheme.titleSmall!.color,
                      ),
                    ),
                    leading: isSelected
                        ? CustomContainer(
                            height: 18.75,
                            width: 18.75,
                            backcolor: Color(0xff9BB8A0),
                            radius: 999,
                            child: Icon(
                              Icons.check,
                              size: 15,
                              color: Colors.black,
                            ),
                          )
                        : Radio(value: index, toggleable: true),
                  ),
                  (index != widget.suggestedList.length - 1)
                      ? Divider(height: 2, color: Color(0xff2D4232))
                      : SizedBox(),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
