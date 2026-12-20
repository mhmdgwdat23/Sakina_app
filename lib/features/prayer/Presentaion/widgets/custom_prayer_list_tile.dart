import 'package:material_ui/material_ui.dart';
import 'package:sakina/features/prayer/Domain/prayer_entities.dart';

class CustomListTileforPrayer extends StatefulWidget {
  const CustomListTileforPrayer({super.key, required this.prayer});
  final Prayer prayer;

  @override
  State<CustomListTileforPrayer> createState() => _CustomListTileforPrayerState();
}

class _CustomListTileforPrayerState extends State<CustomListTileforPrayer> {
  bool isPlaying = false;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.access_time),
        title: Text(widget.prayer.name),
        subtitle: Text(widget.prayer.time),
        trailing: IconButton(
          icon:  Icon( isPlaying ? Icons.pause : Icons.play_arrow),
          onPressed: () {
           setState(() {
             isPlaying = !isPlaying;
           });
           
           
          },
        ),
      ),
    );
  }
}

