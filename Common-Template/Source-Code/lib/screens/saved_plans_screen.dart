import 'package:material_ui/material_ui.dart';

import '../models/plate_plan.dart';
import '../services/plate_service.dart';
import '../theme/app_theme.dart';

class SavedPlansScreen extends StatelessWidget {
  const SavedPlansScreen({
    super.key,
    required this.savedPlates,
    required this.onLoadPlate,
    required this.onDeletePlate,
  });

  final List<SavedPlate> savedPlates;
  final ValueChanged<SavedPlate> onLoadPlate;
  final ValueChanged<String> onDeletePlate;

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
                    'Your saved plates and quick starting points. Load one to adjust it on Build Plate.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.mutedMoss),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (savedPlates.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.xl),
                        child: Center(
                          child: Column(
                            children: [
                              const Icon(Icons.bookmark_border, size: 44, color: AppColors.mutedMoss),
                              const SizedBox(height: AppSpacing.sm),
                              Text('No saved plates yet', style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text(
                                'Build a plate and tap "Save this plate" to keep it here.',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else
                    ...savedPlates.map((plan) => Padding(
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
                                          plan.name,
                                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                                        ),
                                      ),
                                      if (!plan.isPreset)
                                        IconButton(
                                          onPressed: () => onDeletePlate(plan.id),
                                          icon: const Icon(Icons.delete_outline, size: 20),
                                          tooltip: 'Delete saved plate',
                                        ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: AppColors.sageMint,
                                          borderRadius: BorderRadius.circular(AppRadii.pill),
                                        ),
                                        child: Text(
                                          '${plan.target.portionSize.label} portion',
                                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                                color: AppColors.forestGreen,
                                                fontWeight: FontWeight.w700,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    plan.target.summary,
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(service.tipFor(plan.target.mealTime), style: Theme.of(context).textTheme.bodyMedium),
                                  _foodChips(context, plan),
                                  const SizedBox(height: AppSpacing.sm),
                                  OutlinedButton.icon(
                                    onPressed: () => onLoadPlate(plan),
                                    icon: const Icon(Icons.tune, size: 18),
                                    label: const Text('Load on Build Plate'),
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

  Widget _foodChips(BuildContext context, SavedPlate plan) {
    final foods = FoodGroup.values
        .expand((group) => plan.foodsFor(group))
        .toList();
    if (foods.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: foods.map((food) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.vegetableLight,
              borderRadius: BorderRadius.circular(AppRadii.pill),
            ),
            child: Text(food, style: Theme.of(context).textTheme.labelSmall),
          );
        }).toList(),
      ),
    );
  }
}
