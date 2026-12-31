import '../models/plate_plan.dart';

class PlateService {
  static const List<String> vegetableIdeas = [
    'Leafy salad',
    'Roasted broccoli',
    'Tomato & cucumber',
    'Steamed carrots',
    'Sauteed greens',
  ];

  static const List<String> proteinIdeas = [
    'Grilled chicken',
    'Eggs or tofu',
    'Lentils or beans',
    'Fish fillet',
    'Greek yogurt',
  ];

  static const List<String> grainIdeas = [
    'Brown rice',
    'Whole-wheat roti',
    'Quinoa',
    'Oats',
    'Sweet potato',
  ];

  static const Map<MealTime, String> mealTips = {
    MealTime.breakfast:
        'Pair fiber-rich carbs with protein to stay full through the morning.',
    MealTime.lunch:
        'Build half your plate with vegetables to keep lunch satisfying but light.',
    MealTime.dinner:
        'Keep grains moderate at dinner and add colorful vegetables for balance.',
  };

  PortionTarget targetFor({
    required DietaryGoal goal,
    required MealTime mealTime,
    required PortionSize portionSize,
  }) {
    // mealTime/portionSize are carried in the target for display and future tuning.
    return PortionTarget(
      goal: goal,
      mealTime: mealTime,
      portionSize: portionSize,
      vegetables: goal.vegetables,
      protein: goal.protein,
      grains: goal.grains,
    );
  }

  List<String> ideasFor(FoodGroup group) {
    switch (group) {
      case FoodGroup.vegetables:
        return vegetableIdeas;
      case FoodGroup.protein:
        return proteinIdeas;
      case FoodGroup.grains:
        return grainIdeas;
    }
  }

  String tipFor(MealTime mealTime) => mealTips[mealTime] ?? '';

  int deltaPercent(PortionTarget actual, PortionTarget target, FoodGroup group) {
    return (actual.forGroup(group) * 100).round() -
        (target.forGroup(group) * 100).round();
  }

  int maxVariancePercent(PortionTarget actual, PortionTarget target) {
    return FoodGroup.values
        .map((g) => deltaPercent(actual, target, g).abs())
        .reduce((a, b) => a > b ? a : b);
  }

  String feedbackFor(PortionTarget actual, PortionTarget target) {
    final variance = maxVariancePercent(actual, target);
    if (variance <= 3) {
      return 'Right on target for your ${target.goal.label.toLowerCase()} goal.';
    }
    final vegDelta = deltaPercent(actual, target, FoodGroup.vegetables);
    final proteinDelta = deltaPercent(actual, target, FoodGroup.protein);
    final grainDelta = deltaPercent(actual, target, FoodGroup.grains);
    final biggest = [
      (amount: vegDelta.abs(), label: 'vegetables', sign: vegDelta),
      (amount: proteinDelta.abs(), label: 'protein', sign: proteinDelta),
      (amount: grainDelta.abs(), label: 'grains', sign: grainDelta),
    ]..sort((a, b) => b.amount.compareTo(a.amount));
    final top = biggest.first;
    if (top.sign > 0) {
      return 'A little more ${top.label} than your ${target.goal.label.toLowerCase()} target — try easing back by ${top.amount}%.';
    }
    return 'Your plate has ${top.amount}% less ${top.label} than your ${target.goal.label.toLowerCase()} target.';
  }

  PortionTarget averageOf(Iterable<PortionTarget> targets) {
    final list = targets.toList();
    if (list.isEmpty) {
      const baseline = DietaryGoal.balanced;
      return PortionTarget(
        goal: baseline,
        mealTime: MealTime.lunch,
        portionSize: PortionSize.medium,
        vegetables: baseline.vegetables,
        protein: baseline.protein,
        grains: baseline.grains,
      );
    }
    final veg = list.map((t) => t.vegetables).reduce((a, b) => a + b) / list.length;
    final pro = list.map((t) => t.protein).reduce((a, b) => a + b) / list.length;
    return PortionTarget(
      goal: DietaryGoal.balanced,
      mealTime: MealTime.lunch,
      portionSize: PortionSize.medium,
      vegetables: veg,
      protein: pro,
      grains: (1.0 - veg - pro).toDouble(),
    );
  }

  int balanceScore(PortionTarget actual, PortionTarget target) {
    final totalDeviation = FoodGroup.values
        .map((g) => deltaPercent(actual, target, g).abs())
        .reduce((a, b) => a + b);
    final penalty = (totalDeviation / 2).round();
    return (100 - penalty).clamp(0, 100);
  }
}
