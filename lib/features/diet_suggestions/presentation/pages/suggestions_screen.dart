import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_step_header.dart';
import '../../../profile/domain/entities/user_profile.dart';

class SuggestionsScreen extends StatelessWidget {
  const SuggestionsScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final bmi = profile.heightCm > 0
        ? profile.weightKg /
              ((profile.heightCm / 100) * (profile.heightCm / 100))
        : 0;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppStepHeader(step: 2, title: 'Food ideas'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Your plate, ${profile.name.isEmpty ? 'friend' : profile.name.split(' ').first}',
                          style: const TextStyle(
                            fontSize: 28,
                            height: 1.1,
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                            letterSpacing: -.6,
                          ),
                        ),
                      ),
                      const Text('🥑', style: TextStyle(fontSize: 35)),
                    ],
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'A thoughtful starting point for your daily meals.',
                    style: TextStyle(color: Color(0xFF727B70), fontSize: 14),
                  ),
                  const SizedBox(height: 19),
                  Container(
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: AppColors.forest,
                      borderRadius: BorderRadius.circular(23),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.auto_awesome,
                          color: Color(0xFFE9D98C),
                        ),
                        const SizedBox(width: 11),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${profile.goal} • ${profile.heightCm.toStringAsFixed(0)} cm • ${profile.weightKg.toStringAsFixed(1)} kg',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'BMI ${bmi.toStringAsFixed(1)}  ·  Sample ideas, ready to personalize',
                                style: const TextStyle(
                                  color: Color(0xFFDCE8D8),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'A balanced day',
                    style: TextStyle(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w800,
                      fontSize: 19,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const _MealCard(
                    emoji: '🌞',
                    meal: 'Breakfast',
                    time: '8:00 AM',
                    name: 'Greek yogurt & berry bowl',
                    detail: 'Greek yogurt · oats · berries · chia seeds',
                    tint: Color(0xFFF4EBCF),
                  ),
                  const _MealCard(
                    emoji: '🥗',
                    meal: 'Lunch',
                    time: '1:00 PM',
                    name: 'Lentil & roasted veg bowl',
                    detail: 'Brown rice · lentils · greens · tahini',
                    tint: Color(0xFFE3EEDB),
                  ),
                  const _MealCard(
                    emoji: '🍎',
                    meal: 'Snack',
                    time: '4:00 PM',
                    name: 'Apple with almond butter',
                    detail: 'One apple · 1 tbsp almond butter',
                    tint: Color(0xFFF3E4D8),
                  ),
                  const _MealCard(
                    emoji: '🌙',
                    meal: 'Dinner',
                    time: '7:30 PM',
                    name: 'Salmon & greens plate',
                    detail: 'Baked salmon · quinoa · seasonal greens',
                    tint: Color(0xFFE4E9F0),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F1DC),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.lightbulb_outline,
                          color: AppColors.forest,
                          size: 20,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Drink water regularly through the day. These sample ideas are educational and aren’t medical advice; a dietitian can tailor a plan to your health needs.',
                            style: TextStyle(
                              color: Color(0xFF59634F),
                              height: 1.45,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Edit my details'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.forest,
                      side: const BorderSide(color: Color(0xFFD6E1D1)),
                      minimumSize: const Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MealCard extends StatelessWidget {
  const _MealCard({
    required this.emoji,
    required this.meal,
    required this.time,
    required this.name,
    required this.detail,
    required this.tint,
  });
  final String emoji, meal, time, name, detail;
  final Color tint;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: .9),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: const Color(0xFFECEBDD)),
    ),
    child: Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: tint,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.center,
          child: Text(emoji, style: const TextStyle(fontSize: 25)),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    meal,
                    style: const TextStyle(
                      color: AppColors.forest,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    time,
                    style: const TextStyle(
                      color: Color(0xFF90958B),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                name,
                style: const TextStyle(
                  color: AppColors.ink,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                detail,
                style: const TextStyle(
                  color: Color(0xFF777F74),
                  fontSize: 11.5,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
