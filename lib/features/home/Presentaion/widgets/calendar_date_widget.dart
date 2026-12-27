import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/const/widgets/custom_container.dart';

import '../cubit/calendar_cubit.dart';
import '../cubit/calendar_state.dart';

class CalendarDateWidget extends StatelessWidget {
  const CalendarDateWidget({super.key});

  static const List<String> gregorianMonths = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  static const List<String> hijriMonths = [
    'محرم',
    'صفر',
    'ربيع الأول',
    'ربيع الآخر',
    'جمادى الأولى',
    'جمادى الآخرة',
    'رجب',
    'شعبان',
    'رمضان',
    'شوال',
    'ذو القعدة',
    'ذو الحجة',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CalendarCubit, CalendarState>(
      builder: (context, state) {
        if (state is CalendarLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is CalendarError) {
          return Center(child: Text(state.message));
        }

        if (state is CalendarLoaded) {
          final calendar = state.calendar;

          final gregorianDate = calendar.gregorianDate;

          final gregorianText =
              '${gregorianDate.day} '
              '${gregorianMonths[gregorianDate.month - 1]} '
              '${gregorianDate.year}';

          final hijriText =
              '${calendar.hijriDay} '
              '${hijriMonths[calendar.hijriMonth - 1]} '
              '${calendar.hijriYear} هـ';
          print(hijriText);
          print(gregorianText);
          return Row(
            mainAxisSize: .min,
            mainAxisAlignment: .spaceAround,
            children: [
              Text(gregorianText),
              CustomContainer(
                height: 16,
                width: 2,
                backcolor: Color(0xff323A33),
              ),
              Text(hijriText, style: Theme.of(context).textTheme.titleMedium),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
