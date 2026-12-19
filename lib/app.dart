import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'features/profile/presentation/pages/profile_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'EatRight',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    home: const ProfileScreen(),
  );
}
