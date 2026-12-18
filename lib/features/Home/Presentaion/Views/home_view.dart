import 'package:material_ui/material_ui.dart';
import 'package:sakina/features/Home/Domain/prayer_entities.dart';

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
          CustomListTileforPrayer(prayer: Prayer(id: '1', name: 'Fajr', time: '05:00 AM', isNotificationEnabled: true, athanPath: '')),
          CustomListTileforPrayer(prayer: Prayer(id: '2', name: 'Dhuhr', time: '12:00 PM', isNotificationEnabled: true, athanPath: '')),
          CustomListTileforPrayer(prayer: Prayer(id: '3', name: 'Asr', time: '03:00 PM', isNotificationEnabled: true, athanPath: '')),
          CustomListTileforPrayer(prayer: Prayer(id: '4', name: 'Maghrib', time: '06:00 PM', isNotificationEnabled: true, athanPath: '')),
          CustomListTileforPrayer(prayer: Prayer(id: '5', name: 'Isha', time: '08:00 PM', isNotificationEnabled: true, athanPath: '')),

        ],
      )
      
    );
  }
}
class CustomListTileforPrayer extends StatelessWidget {
  const CustomListTileforPrayer({super.key, required this.prayer});
  final Prayer prayer;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.access_time),
        title: Text(prayer.name),
        subtitle: Text(prayer.time),
        trailing: const Icon(Icons.play_arrow),
        onTap: () {
          // Handle tap event
        },
      ),
    );
  }
}

