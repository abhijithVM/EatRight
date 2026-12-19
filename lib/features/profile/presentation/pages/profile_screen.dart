import 'package:eatright/features/profile/presentation/bloc/user_details_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_dropdown_form_field.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/app_text_form_field.dart';
import '../../domain/entities/user_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();

  String? _gender;
  String _fitnessGoal = 'Weight loss';

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  void _continue() {
    if (!_formKey.currentState!.validate()) return;

    final profile = UserProfile(
      name: _nameController.text.trim(),
      age: int.parse(_ageController.text),
      gender: _gender!,
      weightKg: double.parse(_weightController.text),
      heightCm: double.parse(_heightController.text),
      id: 0, // Generate or fetch this ID from a database.
      targetWeight: 0, // Ask the user or calculate this value later.
    );

    context.read<UserDetailsBloc>().add(SaveUserDetails(profile));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('User profile')),
    body: SafeArea(
      child: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            AppTextFormField(
              controller: _nameController,
              labelText: 'Name',
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Enter your name'
                  : null,
            ),
            const SizedBox(height: 16),
            AppTextFormField(
              controller: _ageController,
              labelText: 'Age',
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              validator: (value) {
                final age = int.tryParse(value ?? '');
                return age == null || age < 1 || age > 120
                    ? 'Enter a valid age'
                    : null;
              },
            ),
            const SizedBox(height: 16),
            AppDropdownFormField<String>(
              labelText: 'Sex',
              initialValue: _gender,
              items: const [
                DropdownMenuItem(value: 'Female', child: Text('Female')),
                DropdownMenuItem(value: 'Male', child: Text('Male')),
                DropdownMenuItem(value: 'Other', child: Text('Other')),
                DropdownMenuItem(
                  value: 'Prefer not to say',
                  child: Text('Prefer not to say'),
                ),
              ],
              onChanged: (value) => setState(() => _gender = value),
              validator: (value) => value == null ? 'Select your sex' : null,
            ),
            const SizedBox(height: 16),
            AppTextFormField(
              controller: _weightController,
              labelText: 'Weight',
              suffixText: 'kg',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textInputAction: TextInputAction.next,
              validator: _positiveNumberValidator,
            ),
            const SizedBox(height: 16),
            AppTextFormField(
              controller: _heightController,
              labelText: 'Height',
              suffixText: 'cm',
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textInputAction: TextInputAction.done,
              validator: _positiveNumberValidator,
            ),
            const SizedBox(height: 16),
            AppDropdownFormField<String>(
              labelText: 'Fitness goal',
              initialValue: _fitnessGoal,
              items: const [
                DropdownMenuItem(
                  value: 'Weight loss',
                  child: Text('Weight loss'),
                ),
                DropdownMenuItem(
                  value: 'Weight gain',
                  child: Text('Weight gain'),
                ),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _fitnessGoal = value);
              },
            ),
            const SizedBox(height: 24),
            AppPrimaryButton(label: 'Continue', onPressed: _continue),
          ],
        ),
      ),
    ),
  );
}

String? _positiveNumberValidator(String? value) {
  final number = double.tryParse(value ?? '');
  return number == null || number <= 0 ? 'Enter a valid number' : null;
}
