import 'package:material_ui/material_ui.dart';

/// Full-width primary action button shared by feature screens.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    height: 52,
    child: FilledButton(onPressed: onPressed, child: Text(label)),
  );
}
