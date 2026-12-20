import 'package:eatright/features/diet_suggestions/presentation/bloc/diet_suggestion_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_dropdown_form_field.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/app_text_form_field.dart';
import '../../domain/entities/profile_enums.dart';
import '../../../diet_suggestions/presentation/pages/suggestions_screen.dart';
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

  Gender? _gender;
  FitnessGoal _fitnessGoal = FitnessGoal.weightLoss;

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
      gender: _gender ?? Gender.preferNotToSay,
      weightKg: double.parse(_weightController.text),
      heightCm: double.parse(_heightController.text),
      fitnessGoal: _fitnessGoal,
    );

    context.read<DietSuggestionBloc>().add(GenerateDietSuggestions(profile));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DietSuggestionBloc, DietSuggestionState>(
      listener: (context, state) {
        if (state is DietSuggestionLoaded) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => SuggestionsScreen(meals: state.meals),
            ),
          );
        } else if (state is DietSuggestionError) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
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
                AppDropdownFormField<Gender>(
                  labelText: 'Gender',
                  initialValue: _gender,
                  items: const [
                    DropdownMenuItem(
                      value: Gender.female,
                      child: Text('Female'),
                    ),
                    DropdownMenuItem(value: Gender.male, child: Text('Male')),
                    DropdownMenuItem(value: Gender.other, child: Text('Other')),
                    DropdownMenuItem(
                      value: Gender.preferNotToSay,
                      child: Text('Prefer not to say'),
                    ),
                  ],
                  onChanged: (value) => setState(() => _gender = value),
                  validator: (value) =>
                      value == null ? 'Select your gender' : null,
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
                AppDropdownFormField<FitnessGoal>(
                  labelText: 'Fitness goal',
                  initialValue: _fitnessGoal,
                  items: const [
                    DropdownMenuItem(
                      value: FitnessGoal.weightLoss,
                      child: Text('Weight loss'),
                    ),
                    DropdownMenuItem(
                      value: FitnessGoal.weightGain,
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
      ),
    );
  }
}

String? _positiveNumberValidator(String? value) {
  final number = double.tryParse(value ?? '');
  return number == null || number <= 0 ? 'Enter a valid number' : null;
}
