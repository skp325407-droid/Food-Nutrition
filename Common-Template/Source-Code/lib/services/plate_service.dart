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
}
