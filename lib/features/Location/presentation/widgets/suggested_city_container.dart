import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';
//import 'package:sakina/features/Location/Data/model/location_countery_model.dart';
import 'package:sakina/features/Location/domain/location_entites.dart';
import 'package:sakina/features/Location/presentation/locationCubit/location_cubit.dart';

class SuggestedCountryContainer extends StatefulWidget {
  const SuggestedCountryContainer({super.key, required this.suggestedList});
  final List<CityLocatedEntity> suggestedList;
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
        if (value == null) {
          return;
        }
        print(value);
        setState(() {
          _selectedindex = value;
        });
        context.read<LocationCubit>().setlocationMOdel =
            widget.suggestedList[value];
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
                  RadioListTile<int>(
                    value: index,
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
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    subtitle: Text(
                      widget.suggestedList[index].countryName!,
                      textAlign: .right,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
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
