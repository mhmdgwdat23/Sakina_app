import 'package:material_ui/material_ui.dart';

class CustomAllertDialog extends StatelessWidget {
  const CustomAllertDialog({
    super.key,
    required this.applicationName,
    required this.applicationtitle,
    required this.applicationButtonAllowedName,
    required this.applicationButtonAllowedOnPressed,
    required this.applicationtButtonrejectedName,
    required this.applicationButtonrejectedOnPressed,
  });
  final String applicationName;
  final String applicationtitle;
  final String applicationButtonAllowedName;
  final VoidCallback applicationButtonAllowedOnPressed;
  final String applicationtButtonrejectedName;
  final VoidCallback applicationButtonrejectedOnPressed;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        //height: 170,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            textDirection: .rtl,
            children: [
              Text(
                applicationName,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SizedBox(height: 10),

              Text(
                applicationtitle,
                textDirection: .rtl,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  IconButton(
                    onPressed: applicationButtonAllowedOnPressed,
                    icon: Text(
                      applicationButtonAllowedName,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                  SizedBox(width: 15),
                  IconButton(
                    onPressed: applicationButtonrejectedOnPressed,
                    icon: Text(
                      applicationtButtonrejectedName,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                  Spacer(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
