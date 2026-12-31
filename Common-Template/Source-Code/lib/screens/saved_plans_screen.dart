import 'package:material_ui/material_ui.dart';

import '../models/plate_plan.dart';
import '../services/plate_service.dart';
import '../theme/app_theme.dart';

class SavedPlansScreen extends StatelessWidget {
  const SavedPlansScreen({super.key, required this.onBuildPlate});

  final VoidCallback onBuildPlate;

  static const List<PortionTarget> _presets = [
    PortionTarget(
      goal: DietaryGoal.balanced,
      mealTime: MealTime.lunch,
      portionSize: PortionSize.medium,
      vegetables: 0.50,
      protein: 0.25,
      grains: 0.25,
    ),
    PortionTarget(
      goal: DietaryGoal.weightLoss,
      mealTime: MealTime.dinner,
      portionSize: PortionSize.small,
      vegetables: 0.50,
      protein: 0.30,
      grains: 0.20,
    ),
    PortionTarget(
      goal: DietaryGoal.muscleGain,
      mealTime: MealTime.lunch,
      portionSize: PortionSize.large,
      vegetables: 0.40,
      protein: 0.35,
      grains: 0.25,
    ),
    PortionTarget(
      goal: DietaryGoal.energyBoost,
      mealTime: MealTime.breakfast,
      portionSize: PortionSize.medium,
      vegetables: 0.40,
      protein: 0.20,
      grains: 0.40,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final service = PlateService();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.sm),
                  Text('Saved Plans', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(
                    'Quick starting points by goal and meal time. Open Build Plate to try your own mix.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.mutedMoss),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ..._presets.map((plan) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${plan.goal.label} • ${plan.mealTime.label}',
                                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: AppColors.sageMint,
                                        borderRadius: BorderRadius.circular(AppRadii.pill),
                                      ),
                                      child: Text(
                                        '${plan.portionSize.label} portion',
                                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                              color: AppColors.forestGreen,
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(plan.summary, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss)),
                                const SizedBox(height: 8),
                                Text(service.tipFor(plan.mealTime), style: Theme.of(context).textTheme.bodyMedium),
                                const SizedBox(height: AppSpacing.sm),
                                OutlinedButton.icon(
                                  onPressed: onBuildPlate,
                                  icon: const Icon(Icons.tune, size: 18),
                                  label: const Text('Adjust on Build Plate'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
