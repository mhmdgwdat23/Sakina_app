import 'package:material_ui/material_ui.dart';
import 'package:sakina/core/Routes/material_route.dart';
import 'package:sakina/core/const/theme/theme.dart';
import 'package:sakina/features/onboarding/presentation/views/intro_view.dart';

class Sakina extends StatelessWidget {
  const Sakina({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: routes,
        initialRoute: IntroView.id,
        title: 'Sakina',
        theme: AppTheme.theme,
      ),
    );
  }
}
