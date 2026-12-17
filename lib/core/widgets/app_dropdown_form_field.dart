import 'package:material_ui/material_ui.dart';

/// Dropdown input with the app-wide form-field styling.
class AppDropdownFormField<T extends Object> extends StatelessWidget {
  const AppDropdownFormField({
    super.key,
    required this.labelText,
    required this.items,
    required this.onChanged,
    this.initialValue,
    this.validator,
  });

  final String labelText;
  final List<DropdownMenuItem<T>> items;
  final T? initialValue;
  final ValueChanged<T?> onChanged;
  final String? Function(T?)? validator;

  @override
  Widget build(BuildContext context) => DropdownButtonFormField<T>(
    initialValue: initialValue,
    decoration: InputDecoration(labelText: labelText),
    items: items,
    onChanged: onChanged,
    validator: validator,
  );
}
