import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_step_header.dart';
import '../../domain/entities/user_profile.dart';
import '../../../diet_suggestions/presentation/pages/suggestions_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _mobile = TextEditingController();
  final _otp = TextEditingController();
  final _height = TextEditingController();
  final _weight = TextEditingController();
  final _illness = TextEditingController();
  String _goal = 'Lose weight';
  XFile? _photo;
  bool _otpSent = false;
  bool _verified = false;

  Future<void> _pickPhoto() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1400,
      imageQuality: 85,
    );
    if (image != null) setState(() => _photo = image);
  }

  void _sendOtp() {
    if (_mobile.text.trim().length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid mobile number first.')),
      );
      return;
    }
    setState(() {
      _otpSent = true;
      _verified = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Demo OTP sent. Use 1234 to verify.')),
    );
  }

  void _verifyOtp() {
    setState(() => _verified = _otp.text.trim() == '1234');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _verified ? 'Mobile number verified.' : 'For this demo, enter 1234.',
        ),
      ),
    );
  }

  void _continue() {
    if (!_formKey.currentState!.validate()) return;
    final profile = UserProfile(
      name: _name.text.trim(),
      heightCm: double.parse(_height.text),
      weightKg: double.parse(_weight.text),
      goal: _goal,
    );
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => SuggestionsScreen(profile: profile)),
    );
  }

  @override
  void dispose() {
    for (final c in [_name, _mobile, _otp, _height, _weight, _illness]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      children: [
        const Positioned(right: -65, top: 135, child: _BackdropMotif()),
        SafeArea(
          child: Column(
            children: [
              const AppStepHeader(step: 1, title: 'Your profile'),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
                    children: [
                      const Text(
                        'A little about you',
                        style: TextStyle(
                          fontSize: 29,
                          height: 1.1,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                          letterSpacing: -.6,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Your starting point for a plan that feels like yours.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF727B70),
                        ),
                      ),
                      const SizedBox(height: 22),
                      _SectionCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const _SectionTitle(
                              icon: Icons.person_outline,
                              title: 'Personal details',
                            ),
                            const SizedBox(height: 17),
                            _label('Full name'),
                            TextFormField(
                              controller: _name,
                              textCapitalization: TextCapitalization.words,
                              decoration: const InputDecoration(
                                hintText: 'e.g. Alex Morgan',
                                prefixIcon: Icon(Icons.badge_outlined),
                              ),
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Please enter your name'
                                  : null,
                            ),
                            const SizedBox(height: 15),
                            _label('Mobile number'),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _mobile,
                                    keyboardType: TextInputType.phone,
                                    decoration: const InputDecoration(
                                      hintText: '+91  98765 43210',
                                      prefixIcon: Icon(Icons.phone_outlined),
                                    ),
                                    validator: (v) =>
                                        (v == null || v.trim().length < 8)
                                        ? 'Enter a valid mobile number'
                                        : null,
                                  ),
                                ),
                                const SizedBox(width: 9),
                                SizedBox(
                                  height: 54,
                                  child: OutlinedButton(
                                    onPressed: _sendOtp,
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: AppColors.forest,
                                      side: const BorderSide(
                                        color: Color(0xFFD6E1D1),
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                    ),
                                    child: Text(
                                      _otpSent ? 'Resend' : 'Get OTP',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (_otpSent) ...[
                              const SizedBox(height: 11),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: _otp,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        hintText: 'Enter 4-digit OTP',
                                        prefixIcon: Icon(Icons.lock_outline),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 9),
                                  IconButton.filledTonal(
                                    onPressed: _verifyOtp,
                                    icon: Icon(
                                      _verified
                                          ? Icons.check
                                          : Icons.verified_user_outlined,
                                    ),
                                    tooltip: 'Verify OTP',
                                  ),
                                ],
                              ),
                              Text(
                                _verified
                                    ? 'Number verified'
                                    : 'Demo flow: enter 1234 to verify',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _verified
                                      ? AppColors.forest
                                      : Colors.black54,
                                ),
                              ),
                            ],
                            const SizedBox(height: 19),
                            _label('Height & weight'),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _height,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                    decoration: const InputDecoration(
                                      hintText: '170',
                                      suffixText: 'cm',
                                      prefixIcon: Icon(Icons.height),
                                    ),
                                    validator: _positiveNumber,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: TextFormField(
                                    controller: _weight,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                    decoration: const InputDecoration(
                                      hintText: '68',
                                      suffixText: 'kg',
                                      prefixIcon: Icon(
                                        Icons.monitor_weight_outlined,
                                      ),
                                    ),
                                    validator: _positiveNumber,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      _SectionCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const _SectionTitle(
                              icon: Icons.flag_outlined,
                              title: 'Your wellness goals',
                            ),
                            const SizedBox(height: 7),
                            const Text(
                              'Choose what you’re working toward',
                              style: TextStyle(
                                color: Color(0xFF777F74),
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children:
                                  ['Lose weight', 'Gain weight', 'Maintain']
                                      .map(
                                        (g) => ChoiceChip(
                                          label: Text(g),
                                          selected: _goal == g,
                                          onSelected: (_) =>
                                              setState(() => _goal = g),
                                          selectedColor: const Color(
                                            0xFFE1EBD9,
                                          ),
                                          backgroundColor: const Color(
                                            0xFFF7F7F1,
                                          ),
                                          labelStyle: TextStyle(
                                            color: _goal == g
                                                ? AppColors.forest
                                                : AppColors.ink,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      )
                                      .toList(),
                            ),
                            const SizedBox(height: 15),
                            _label('Health conditions (optional)'),
                            TextFormField(
                              controller: _illness,
                              maxLines: 2,
                              decoration: const InputDecoration(
                                hintText:
                                    'e.g. diabetes, cholesterol, allergies',
                                prefixIcon: Icon(
                                  Icons.health_and_safety_outlined,
                                ),
                                alignLabelWithHint: true,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Sharing this helps tailor suggestions. Your health comes first.',
                              style: TextStyle(
                                color: Color(0xFF777F74),
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      _SectionCard(
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: _pickPhoto,
                              child: Container(
                                width: 76,
                                height: 76,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF0F3E8),
                                  borderRadius: BorderRadius.circular(20),
                                  image: _photo == null
                                      ? null
                                      : DecorationImage(
                                          image: FileImage(File(_photo!.path)),
                                          fit: BoxFit.cover,
                                        ),
                                ),
                                child: _photo == null
                                    ? const Icon(
                                        Icons.add_a_photo_outlined,
                                        color: AppColors.leaf,
                                        size: 28,
                                      )
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Add a profile photo',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.ink,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'A clear photo helps personalize your experience.',
                                    style: TextStyle(
                                      color: Color(0xFF777F74),
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  GestureDetector(
                                    onTap: _pickPhoto,
                                    child: const Text(
                                      'Choose from gallery  ›',
                                      style: TextStyle(
                                        color: AppColors.forest,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 56,
                        child: FilledButton(
                          onPressed: _continue,
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.forest,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'See my food ideas',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(width: 9),
                              Icon(Icons.arrow_forward_rounded, size: 19),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Center(
                        child: Text(
                          'Your information stays private and secure',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF858B80),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

String? _positiveNumber(String? value) {
  final n = double.tryParse(value ?? '');
  return n == null || n <= 0 ? 'Enter a valid number' : null;
}

Widget _label(String text) => Padding(
  padding: const EdgeInsets.only(bottom: 7),
  child: Text(
    text,
    style: const TextStyle(
      fontWeight: FontWeight.w600,
      color: AppColors.ink,
      fontSize: 13,
    ),
  ),
);

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: .9),
      borderRadius: BorderRadius.circular(23),
      border: Border.all(color: const Color(0xFFECEBDD)),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0D233D29),
          blurRadius: 18,
          offset: Offset(0, 7),
        ),
      ],
    ),
    child: child,
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.icon, required this.title});
  final IconData icon;
  final String title;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: const Color(0xFFEAF0E4),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Icon(icon, size: 19, color: AppColors.forest),
      ),
      const SizedBox(width: 10),
      Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
        ),
      ),
    ],
  );
}

class _BackdropMotif extends StatelessWidget {
  const _BackdropMotif();
  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Opacity(
      opacity: .08,
      child: Transform.rotate(
        angle: -.3,
        child: const Icon(Icons.eco_rounded, size: 240, color: AppColors.leaf),
      ),
    ),
  );
}
