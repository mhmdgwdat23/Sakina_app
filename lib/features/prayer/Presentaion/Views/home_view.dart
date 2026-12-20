import 'package:material_ui/material_ui.dart';
import 'package:sakina/features/prayer/Domain/prayer_entities.dart';
import 'package:sakina/features/prayer/Presentaion/widgets/custom_prayer_list_tile.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sakina'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          CustomListTileforPrayer(prayer: Prayer(id: '1', name: 'Fajr', time: '05:00 AM', isNotificationEnabled: true, athanPath: 'athanSound/الفجر.mp3')),
          CustomListTileforPrayer(prayer: Prayer(id: '2', name: 'Dhuhr', time: '12:00 PM', isNotificationEnabled: true, athanPath: 'athanSound/الظهر.mp3')),
          CustomListTileforPrayer(prayer: Prayer(id: '3', name: 'Asr', time: '03:00 PM', isNotificationEnabled: true, athanPath: 'athanSound/العصر.mp3')),
          CustomListTileforPrayer(prayer: Prayer(id: '4', name: 'Maghrib', time: '06:00 PM', isNotificationEnabled: true, athanPath: 'athanSound/المغرب.mp3')),
          CustomListTileforPrayer(prayer: Prayer(id: '5', name: 'Isha', time: '08:00 PM', isNotificationEnabled: true, athanPath: 'athanSound/العشاء.mp3')),

        ],
      )
      
    );
  }
}
