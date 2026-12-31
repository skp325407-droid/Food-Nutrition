import 'package:material_ui/material_ui.dart';

import '../models/plate_plan.dart';
import '../services/plate_service.dart';
import '../theme/app_theme.dart';

class DailyBalanceScreen extends StatelessWidget {
  const DailyBalanceScreen({
    super.key,
    required this.dailyMeals,
    required this.onClearMeal,
    required this.onBuildMeal,
  });

  final Map<MealTime, SavedPlate> dailyMeals;
  final ValueChanged<MealTime> onClearMeal;
  final ValueChanged<MealTime> onBuildMeal;

  @override
  Widget build(BuildContext context) {
    final service = PlateService();
    final logged = MealTime.values.where((m) => dailyMeals.containsKey(m)).toList();
    final average = service.averageOf(logged.map((m) => dailyMeals[m]!.target));
    final balanceScore = logged.isEmpty ? 0 : service.balanceScore(average, const PortionTarget(
      goal: DietaryGoal.balanced,
      mealTime: MealTime.lunch,
      portionSize: PortionSize.medium,
      vegetables: 0.50,
      protein: 0.25,
      grains: 0.25,
    ));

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
                  Text('Daily Balance', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(
                    'Add your planned plates to see how the day adds up.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.mutedMoss),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _ProgressCard(
                    loggedCount: logged.length,
                    score: balanceScore,
                    average: average,
                    hasMeals: logged.isNotEmpty,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('Today\'s meals', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: AppSpacing.sm),
                  ...MealTime.values.map((meal) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: _MealSlotCard(
                          mealTime: meal,
                          plate: dailyMeals[meal],
                          service: service,
                          onClear: () => onClearMeal(meal),
                          onBuild: () => onBuildMeal(meal),
                        ),
                      )),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline, size: 20, color: AppColors.mutedMoss),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              'Meals added here stay in memory for the current session only.',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({
    required this.loggedCount,
    required this.score,
    required this.average,
    required this.hasMeals,
  });

  final int loggedCount;
  final int score;
  final PortionTarget average;
  final bool hasMeals;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Day at a glance',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.sageMint,
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                  child: Text(
                    '$loggedCount of ${MealTime.values.length} meals',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppColors.forestGreen,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                for (int i = 0; i < MealTime.values.length; i++) ...[
                  Expanded(
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: i < loggedCount ? AppColors.forestGreen : AppColors.plateRim,
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                      ),
                    ),
                  ),
                  if (i != MealTime.values.length - 1) const SizedBox(width: 6),
                ],
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            if (!hasMeals)
              Text(
                'Assign a breakfast, lunch, or dinner plate below to see your average food-group balance for the day.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.mutedMoss),
              )
            else ...[
              Row(
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: AppColors.sageMint,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.softStone),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$score',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: AppColors.forestGreen,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          Text('balance', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.mutedMoss)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Average across logged meals', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text(average.summary, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.mutedMoss)),
                        const SizedBox(height: 4),
                        Text(
                          'Balanced-day guide: 50% vegetables, 25% protein, 25% grains.',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              _DailyPercentRow(label: 'Vegetables', value: average.vegetables, target: 0.50, color: AppColors.vegetable),
              const SizedBox(height: AppSpacing.sm),
              _DailyPercentRow(label: 'Protein', value: average.protein, target: 0.25, color: AppColors.protein),
              const SizedBox(height: AppSpacing.sm),
              _DailyPercentRow(label: 'Grains', value: average.grains, target: 0.25, color: AppColors.grain),
            ],
          ],
        ),
      ),
    );
  }
}

class _DailyPercentRow extends StatelessWidget {
  const _DailyPercentRow({
    required this.label,
    required this.value,
    required this.target,
    required this.color,
  });

  final String label;
  final double value;
  final double target;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final pct = (value * 100).round();
    final targetPct = (target * 100).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
            Text('$pct% (target $targetPct%)', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: color, fontWeight: FontWeight.w700)),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadii.pill),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 10,
            backgroundColor: AppColors.plateRim,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

class _MealSlotCard extends StatelessWidget {
  const _MealSlotCard({
    required this.mealTime,
    required this.plate,
    required this.service,
    required this.onClear,
    required this.onBuild,
  });

  final MealTime mealTime;
  final SavedPlate? plate;
  final PlateService service;
  final VoidCallback onClear;
  final VoidCallback onBuild;

  @override
  Widget build(BuildContext context) {
    final target = plate?.target;
    final foods = plate == null
        ? const <String>[]
        : FoodGroup.values.expand((group) => plate!.foodsFor(group)).toList();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.vegetableLight,
                    borderRadius: BorderRadius.circular(AppRadii.sm),
                  ),
                  child: const Icon(Icons.restaurant_menu, color: AppColors.forestGreen),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(mealTime.label, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                      Text(mealTime.hint, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss)),
                    ],
                  ),
                ),
                if (plate != null)
                  IconButton(
                    onPressed: onClear,
                    icon: const Icon(Icons.close, size: 20),
                    tooltip: 'Clear ${mealTime.label.toLowerCase()}',
                  ),
              ],
            ),
            if (target == null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text('No plate added yet.', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss)),
              const SizedBox(height: AppSpacing.sm),
              OutlinedButton.icon(
                onPressed: onBuild,
                icon: const Icon(Icons.add, size: 18),
                label: Text('Build ${mealTime.label.toLowerCase()} plate'),
              ),
            ] else ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                '${target.goal.label} • ${target.portionSize.label} portion',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(target.summary, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss)),
              const SizedBox(height: 6),
              Text(service.tipFor(mealTime), style: Theme.of(context).textTheme.bodyMedium),
              if (foods.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: foods.map((food) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.sageMint,
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                      ),
                      child: Text(food, style: Theme.of(context).textTheme.labelSmall),
                    );
                  }).toList(),
                ),
              ],
              const SizedBox(height: AppSpacing.sm),
              TextButton.icon(
                onPressed: onBuild,
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: const Text('Adjust meal plate'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
