import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class AppStepHeader extends StatelessWidget {
  const AppStepHeader({super.key, required this.step, required this.title});

  final int step;
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(22, 9, 22, 9),
    child: Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: AppColors.forest,
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(
            Icons.spa_rounded,
            color: AppColors.cream,
            size: 22,
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'EatRight',
          style: TextStyle(
            color: AppColors.forest,
            fontWeight: FontWeight.w800,
            fontSize: 19,
            letterSpacing: -.5,
          ),
        ),
        const Spacer(),
        Text(
          '$step / 2',
          style: const TextStyle(
            color: Color(0xFF80877C),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 72,
          child: LinearProgressIndicator(
            value: step / 2,
            color: AppColors.leaf,
            backgroundColor: const Color(0xFFE5E8D9),
            borderRadius: BorderRadius.circular(8),
            minHeight: 6,
          ),
        ),
      ],
    ),
  );
}
