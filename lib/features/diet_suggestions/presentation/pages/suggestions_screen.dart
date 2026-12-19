import 'package:material_ui/material_ui.dart';

import '../../../profile/domain/entities/user_profile.dart';

class SuggestionsScreen extends StatelessWidget {
  const SuggestionsScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Food suggestions')),
    body: const SizedBox.expand(),
  );
}
