import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/plate_plan.dart';
import '../services/plate_service.dart';
import '../theme/app_theme.dart';

class PlateScreen extends StatefulWidget {
  const PlateScreen({
    super.key,
    required this.onSavePlate,
    required this.onAddToDay,
    this.loadedPlan,
  });

  final ValueChanged<SavedPlate> onSavePlate;
  final ValueChanged<SavedPlate> onAddToDay;
  final SavedPlate? loadedPlan;

  @override
  State<PlateScreen> createState() => _PlateScreenState();
}

class _PlateScreenState extends State<PlateScreen> {
  final PlateService _service = PlateService();
  final Map<FoodGroup, List<String>> _selectedFoods = {
    FoodGroup.vegetables: [],
    FoodGroup.protein: [],
    FoodGroup.grains: [],
  };

  late DietaryGoal _goal;
  late MealTime _mealTime;
  late PortionSize _portionSize;
  late double _vegetables;
  late double _protein;

  @override
  void initState() {
    super.initState();
    _applyPlan(widget.loadedPlan);
  }

  void _applyPlan(SavedPlate? plan) {
    final target = plan?.target;
    _goal = target?.goal ?? DietaryGoal.balanced;
    _mealTime = target?.mealTime ?? MealTime.lunch;
    _portionSize = target?.portionSize ?? PortionSize.medium;
    _vegetables = target?.vegetables ?? _goal.vegetables;
    _protein = target?.protein ?? _goal.protein;
    for (final group in FoodGroup.values) {
      _selectedFoods[group] =
          List<String>.from(plan?.foodsFor(group) ?? const <String>[]);
    }
  }

  double get _grains => 1.0 - _vegetables - _protein;

  PortionTarget get _target => PortionTarget(
        goal: _goal,
        mealTime: _mealTime,
        portionSize: _portionSize,
        vegetables: _vegetables,
        protein: _protein,
        grains: _grains,
      );

  PortionTarget get _goalTarget => _service.targetFor(
        goal: _goal,
        mealTime: _mealTime,
        portionSize: _portionSize,
      );

  void _setGoal(DietaryGoal goal) {
    setState(() {
      _goal = goal;
      _vegetables = goal.vegetables;
      _protein = goal.protein;
    });
  }

  void _toggleFood(FoodGroup group, String food) {
    setState(() {
      final list = _selectedFoods[group] ?? <String>[];
      if (!list.remove(food)) {
        list.add(food);
      }
      _selectedFoods[group] = list;
    });
  }

  void _resetToGoal() {
    setState(() {
      _vegetables = _goalTarget.vegetables;
      _protein = _goalTarget.protein;
    });
  }

  SavedPlate _buildCurrentPlate() {
    return SavedPlate(
      id: 'custom-${DateTime.now().microsecondsSinceEpoch}',
      name: '${_goal.label} • ${_mealTime.label}',
      target: _target,
      foods: {
        for (final group in FoodGroup.values)
          group: List<String>.from(_selectedFoods[group] ?? const <String>[]),
      },
    );
  }

  void _savePlate() {
    final plan = _buildCurrentPlate();
    widget.onSavePlate(plan);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Plate saved to Saved Plans')),
    );
  }

  void _addToDay() {
    final plan = _buildCurrentPlate();
    widget.onAddToDay(plan);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${_mealTime.label} added to Daily Balance')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final target = _target;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 860;
            final plateCard = _buildPlateCard(context, target, wide);
            final summaryCard = _buildSummaryCard(context, target);
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(theme),
                      const SizedBox(height: AppSpacing.md),
                      _buildControlsCard(context),
                      const SizedBox(height: AppSpacing.md),
                      if (wide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 6, child: plateCard),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(flex: 4, child: summaryCard),
                          ],
                        )
                      else ...[
                        plateCard,
                        const SizedBox(height: AppSpacing.md),
                        summaryCard,
                      ],
                      const SizedBox(height: AppSpacing.md),
                      _buildGroupCards(context, target),
                      const SizedBox(height: AppSpacing.md),
                      _buildTipCard(context),
                      const SizedBox(height: AppSpacing.lg),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.forestGreen,
        borderRadius: BorderRadius.circular(AppRadii.lg),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.md),
            child: Image.asset(
              'assets/images/logo.jpg',
              width: 56,
              height: 52,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.pureWhite.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(AppRadii.md),
                ),
                child: const Icon(Icons.dinner_dining, color: AppColors.pureWhite, size: 30),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PlateCraft',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: AppColors.pureWhite,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Build a balanced plate for your next meal.',
                  style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.sageMint),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlsCard(BuildContext context) {
    final proteinMax = (0.90 - _vegetables).clamp(0.20, 0.80).toDouble();
    final proteinDivisions = ((proteinMax - 0.10) * 100).round();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Customize your plate',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                TextButton.icon(
                  onPressed: _resetToGoal,
                  icon: const Icon(Icons.restart_alt, size: 18),
                  label: const Text('Reset to goal'),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Choose a dietary goal, meal time, and portion size, then fine-tune each food group.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
            ),
            const SizedBox(height: AppSpacing.md),
            _label(context, 'Dietary goal'),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: DietaryGoal.values.map((goal) {
                return ChoiceChip(
                  label: Text(goal.label),
                  selected: _goal == goal,
                  onSelected: (_) => _setGoal(goal),
                );
              }).toList(),
            ),
            const SizedBox(height: 6),
            Text(_goal.description, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss)),
            const SizedBox(height: AppSpacing.md),
            _label(context, 'Meal time'),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: MealTime.values.map((meal) {
                return ChoiceChip(
                  label: Text(meal.label),
                  selected: _mealTime == meal,
                  onSelected: (_) => setState(() => _mealTime = meal),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.md),
            _label(context, 'Portion size'),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: PortionSize.values.map((size) {
                return ChoiceChip(
                  label: Text(size.label),
                  selected: _portionSize == size,
                  onSelected: (_) => setState(() => _portionSize = size),
                );
              }).toList(),
            ),
            const SizedBox(height: 6),
            Text(_portionSize.subtitle, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss)),
            const SizedBox(height: AppSpacing.md),
            const Divider(height: 1),
            const SizedBox(height: AppSpacing.md),
            _label(context, 'Fine-tune your proportions'),
            const SizedBox(height: AppSpacing.sm),
            _SliderRow(
              label: 'Vegetables',
              percent: (_vegetables * 100).round(),
              color: AppColors.vegetable,
              min: 0.10,
              max: 0.70,
              divisions: 60,
              onChanged: (v) => setState(() => _vegetables = v),
            ),
            _SliderRow(
              label: 'Protein',
              percent: (_protein * 100).round(),
              color: AppColors.protein,
              min: 0.10,
              max: proteinMax,
              divisions: proteinDivisions > 0 ? proteinDivisions : 1,
              onChanged: (v) => setState(() => _protein = v),
            ),
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: Row(
                children: [
                  Container(width: 10, height: 10, decoration: const BoxDecoration(color: AppColors.grain, shape: BoxShape.circle)),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    'Grains fill the remainder: ${(_grains * 100).round()}%',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(BuildContext context, String text) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.earthBark,
          ),
    );
  }

  Widget _buildPlateCard(BuildContext context, PortionTarget target, bool wide) {
    final baseSize = wide ? 320.0 : 280.0;
    final plateSize = baseSize * target.portionSize.scale.clamp(0.82, 1.18).toDouble();
    final selectedSummary = FoodGroup.values
        .expand((group) => (target.forGroup(group) > 0 ? _selectedFoods[group] ?? const <String>[] : const <String>[]))
        .toList();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your virtual plate', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(
                        '${target.mealTime.label} • ${target.portionSize.label} portion',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
                      ),
                    ],
                  ),
                ),
                _BalancePill(label: target.balanceLabel),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: SizedBox(
                width: plateSize,
                height: plateSize,
                child: CustomPaint(
                  painter: _PlatePainter(target: target),
                  child: Center(
                    child: Container(
                      width: baseSize * 0.28,
                      height: baseSize * 0.28,
                      decoration: BoxDecoration(
                        color: AppColors.pureWhite.withValues(alpha: 0.92),
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.softStone),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            target.portionSize.label,
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.forestGreen,
                                ),
                          ),
                          Text(
                            'portion',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            const Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.sm,
              alignment: WrapAlignment.center,
              children: [
                _LegendDot(color: AppColors.vegetable, label: 'Vegetables'),
                _LegendDot(color: AppColors.protein, label: 'Protein'),
                _LegendDot(color: AppColors.grain, label: 'Grains'),
              ],
            ),
            if (selectedSummary.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.sm),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('On your plate', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: selectedSummary.map((food) {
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
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, PortionTarget target) {
    final goalTarget = _goalTarget;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Balance review', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(
              'Compared with your ${goalTarget.goal.label.toLowerCase()} ${goalTarget.mealTime.label.toLowerCase()} target.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
            ),
            const SizedBox(height: AppSpacing.md),
            _PercentRow(label: 'Vegetables', value: target.vegetables, color: AppColors.vegetable, delta: _service.deltaPercent(target, goalTarget, FoodGroup.vegetables)),
            const SizedBox(height: AppSpacing.sm),
            _PercentRow(label: 'Protein', value: target.protein, color: AppColors.protein, delta: _service.deltaPercent(target, goalTarget, FoodGroup.protein)),
            const SizedBox(height: AppSpacing.sm),
            _PercentRow(label: 'Grains', value: target.grains, color: AppColors.grain, delta: _service.deltaPercent(target, goalTarget, FoodGroup.grains)),
            const SizedBox(height: AppSpacing.lg),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.sageMint,
                borderRadius: BorderRadius.circular(AppRadii.md),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.check_circle, color: AppColors.forestGreen, size: 20),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          target.balanceLabel,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.forestGreen,
                              ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(target.summary, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 6),
                  Text(
                    _service.feedbackFor(target, goalTarget),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Portion guide: ${target.portionSize.label} (${target.portionSize.subtitle.toLowerCase()}).',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _addToDay,
                    icon: const Icon(Icons.event_available_outlined, size: 18),
                    label: const Text('Add to today'),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _savePlate,
                    icon: const Icon(Icons.bookmark_add_outlined, size: 18),
                    label: const Text('Save plate'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGroupCards(BuildContext context, PortionTarget target) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Choose foods for each group', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text('Tap a suggestion to add it to your plate preview.', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss)),
        const SizedBox(height: AppSpacing.sm),
        LayoutBuilder(builder: (context, constraints) {
          final wide = constraints.maxWidth >= 800;
          final cards = FoodGroup.values
              .map((group) => _GroupCard(
                    group: group,
                    target: target,
                    service: _service,
                    selected: _selectedFoods[group] ?? const <String>[],
                    onToggle: (food) => _toggleFood(group, food),
                  ))
              .toList();
          if (wide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int i = 0; i < cards.length; i++) ...[
                  Expanded(child: cards[i]),
                  if (i != cards.length - 1) const SizedBox(width: AppSpacing.md),
                ],
              ],
            );
          }
          return Column(
            children: [
              for (int i = 0; i < cards.length; i++) ...[
                cards[i],
                if (i != cards.length - 1) const SizedBox(height: AppSpacing.md),
              ],
            ],
          );
        }),
      ],
    );
  }

  Widget _buildTipCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.vegetableLight,
                borderRadius: BorderRadius.circular(AppRadii.sm),
              ),
              child: const Icon(Icons.lightbulb_outline, color: AppColors.forestGreen),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Mindful tip', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(_service.tipFor(_mealTime), style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.mutedMoss)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.label,
    required this.percent,
    required this.color,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final String label;
  final int percent;
  final Color color;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
            Text('$percent%', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700, color: color)),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: color,
            thumbColor: color,
            inactiveTrackColor: color.withValues(alpha: 0.18),
            overlayColor: color.withValues(alpha: 0.12),
          ),
          child: Slider(
            value: (percent / 100.0).clamp(min, max).toDouble(),
            min: min,
            max: max,
            divisions: divisions,
            label: '$percent%',
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class _BalancePill extends StatelessWidget {
  const _BalancePill({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.sageMint,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(color: AppColors.softStone),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppColors.forestGreen,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _PercentRow extends StatelessWidget {
  const _PercentRow({
    required this.label,
    required this.value,
    required this.color,
    required this.delta,
  });
  final String label;
  final double value;
  final Color color;
  final int delta;

  @override
  Widget build(BuildContext context) {
    final pct = (value * 100).round();
    final sign = delta > 0 ? '+' : '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
            if (delta != 0)
              Text(
                '$sign$delta% vs goal',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
              ),
            const SizedBox(width: 8),
            Text('$pct%', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700, color: color)),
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

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.earthBark, fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class _GroupCard extends StatelessWidget {
  const _GroupCard({
    required this.group,
    required this.target,
    required this.service,
    required this.selected,
    required this.onToggle,
  });
  final FoodGroup group;
  final PortionTarget target;
  final PlateService service;
  final List<String> selected;
  final ValueChanged<String> onToggle;

  Color get _color {
    switch (group) {
      case FoodGroup.vegetables:
        return AppColors.vegetable;
      case FoodGroup.protein:
        return AppColors.protein;
      case FoodGroup.grains:
        return AppColors.grain;
    }
  }

  Color get _bg {
    switch (group) {
      case FoodGroup.vegetables:
        return AppColors.vegetableLight;
      case FoodGroup.protein:
        return AppColors.proteinLight;
      case FoodGroup.grains:
        return AppColors.grainLight;
    }
  }

  IconData get _icon {
    switch (group) {
      case FoodGroup.vegetables:
        return Icons.eco_outlined;
      case FoodGroup.protein:
        return Icons.egg_outlined;
      case FoodGroup.grains:
        return Icons.grain;
    }
  }

  @override
  Widget build(BuildContext context) {
    final pct = (target.forGroup(group) * 100).round();
    final ideas = service.ideasFor(group);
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
                  decoration: BoxDecoration(color: _bg, borderRadius: BorderRadius.circular(AppRadii.sm)),
                  child: Icon(_icon, color: _color),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(group.label, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                      Text(group.benefit, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss)),
                    ],
                  ),
                ),
                Text('$pct%', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: _color, fontWeight: FontWeight.w800)),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: ideas.map((idea) {
                return FilterChip(
                  label: Text(idea),
                  selected: selected.contains(idea),
                  selectedColor: _bg,
                  showCheckmark: false,
                  onSelected: (_) => onToggle(idea),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlatePainter extends CustomPainter {
  _PlatePainter({required this.target});
  final PortionTarget target;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    final rimPaint = Paint()..color = AppColors.plateRim..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, rimPaint);
    canvas.drawCircle(center, radius, Paint()..color = AppColors.softStone..style = PaintingStyle.stroke..strokeWidth = 2);

    final plateRect = Rect.fromCircle(center: center, radius: radius - 10);
    var start = -math.pi / 2;
    void drawSlice(double fraction, Color color) {
      final sweep = fraction * 2 * math.pi;
      final paint = Paint()..color = color..style = PaintingStyle.fill;
      canvas.drawArc(plateRect, start, sweep, true, paint);
      start += sweep;
    }

    drawSlice(target.vegetables, AppColors.vegetable);
    drawSlice(target.protein, AppColors.protein);
    drawSlice(target.grains, AppColors.grain);

    final dividerPaint = Paint()
      ..color = AppColors.pureWhite
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    start = -math.pi / 2;
    for (final fraction in [target.vegetables, target.protein, target.grains]) {
      final angle = start;
      final p = Offset(center.dx + (radius - 10) * math.cos(angle), center.dy + (radius - 10) * math.sin(angle));
      canvas.drawLine(center, p, dividerPaint);
      start += fraction * 2 * math.pi;
    }

    canvas.drawCircle(center, radius - 10, Paint()..color = AppColors.pureWhite.withValues(alpha: 0.25)..style = PaintingStyle.stroke..strokeWidth = 2);

    void drawLabel(double startFraction, double fraction, String text) {
      final mid = -math.pi / 2 + (startFraction + fraction / 2) * 2 * math.pi;
      final r = radius * 0.58;
      final pos = Offset(center.dx + r * math.cos(mid), center.dy + r * math.sin(mid));
      final tp = TextPainter(
        text: TextSpan(
          text: text,
          style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, pos - Offset(tp.width / 2, tp.height / 2));
    }

    double offset = 0;
    drawLabel(offset, target.vegetables, '${(target.vegetables * 100).round()}%');
    offset += target.vegetables;
    drawLabel(offset, target.protein, '${(target.protein * 100).round()}%');
    offset += target.protein;
    drawLabel(offset, target.grains, '${(target.grains * 100).round()}%');
  }

  @override
  bool shouldRepaint(covariant _PlatePainter oldDelegate) {
    return oldDelegate.target.vegetables != target.vegetables ||
        oldDelegate.target.protein != target.protein ||
        oldDelegate.target.grains != target.grains;
  }
}
