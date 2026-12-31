import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../models/plate_plan.dart';
import '../services/plate_service.dart';
import '../theme/app_theme.dart';

class PlateScreen extends StatefulWidget {
  const PlateScreen({super.key});

  @override
  State<PlateScreen> createState() => _PlateScreenState();
}

class _PlateScreenState extends State<PlateScreen> {
  final PlateService _service = PlateService();
  DietaryGoal _goal = DietaryGoal.balanced;
  MealTime _mealTime = MealTime.lunch;
  PortionSize _portionSize = PortionSize.medium;

  PortionTarget get _target => _service.targetFor(
        goal: _goal,
        mealTime: _mealTime,
        portionSize: _portionSize,
      );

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
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.pureWhite.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(AppRadii.md),
            ),
            child: const Icon(Icons.dinner_dining, color: AppColors.pureWhite, size: 30),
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
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Customize your plate', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(
              'Choose a dietary goal, meal time, and portion size to see the right balance.',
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
                  onSelected: (_) => setState(() => _goal = goal),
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
    final plateSize = baseSize * target.portionSize.scale.clamp(0.82, 1.18);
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
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, PortionTarget target) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Balance review', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(
              'See how your plate is apportioned for a ${target.goal.label.toLowerCase()} ${target.mealTime.label.toLowerCase()}.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
            ),
            const SizedBox(height: AppSpacing.md),
            _PercentRow(label: 'Vegetables', value: target.vegetables, color: AppColors.vegetable),
            const SizedBox(height: AppSpacing.sm),
            _PercentRow(label: 'Protein', value: target.protein, color: AppColors.protein),
            const SizedBox(height: AppSpacing.sm),
            _PercentRow(label: 'Grains', value: target.grains, color: AppColors.grain),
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
                    'Portion guide: ${target.portionSize.label} (${target.portionSize.subtitle.toLowerCase()}).',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mutedMoss),
                  ),
                ],
              ),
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
        Text('Food group guide', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: AppSpacing.sm),
        LayoutBuilder(builder: (context, constraints) {
          final wide = constraints.maxWidth >= 800;
          final cards = FoodGroup.values
              .map((group) => _GroupCard(group: group, target: target, service: _service))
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
  const _PercentRow({required this.label, required this.value, required this.color});
  final String label;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final pct = (value * 100).round();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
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
  const _GroupCard({required this.group, required this.target, required this.service});
  final FoodGroup group;
  final PortionTarget target;
  final PlateService service;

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
              children: ideas.map((idea) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: _bg,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Text(idea, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.earthBark)),
              )).toList(),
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
    final rimRect = Rect.fromCircle(center: center, radius: radius);
    final plateRect = Rect.fromCircle(center: center, radius: radius - 10);

    final rimPaint = Paint()..color = AppColors.plateRim..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, rimPaint);
    canvas.drawCircle(center, radius, Paint()..color = AppColors.softStone..style = PaintingStyle.stroke..strokeWidth = 2);

    var start = -math.pi / 2;
    void drawSlice(double fraction, Color color) {
      final sweep = fraction * 2 * math.pi;
      final paint = Paint()..color = color..style = PaintingStyle.fill;
      canvas.drawArc(plateRect, start, sweep, true, paint);
      start += sweep;
    }

    // Half plate vegetables, quarter protein, quarter grains (by target).
    drawSlice(target.vegetables, AppColors.vegetable);
    drawSlice(target.protein, AppColors.protein);
    drawSlice(target.grains, AppColors.grain);

    // Divider lines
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

    // Inner plate shine/border
    canvas.drawCircle(center, radius - 10, Paint()..color = AppColors.pureWhite.withValues(alpha: 0.25)..style = PaintingStyle.stroke..strokeWidth = 2);

    // Labels on slices
    void drawLabel(double midFractionStart, double fraction, String text) {
      final mid = -math.pi / 2 + (midFractionStart + fraction / 2) * 2 * math.pi;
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
