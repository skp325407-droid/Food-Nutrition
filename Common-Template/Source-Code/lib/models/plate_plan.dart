enum DietaryGoal {
  balanced('Balanced', 'A steady everyday mix for general wellness.', 0.25, 0.25, 0.50),
  weightLoss('Weight loss', 'More vegetables, lighter grains for a calorie-aware plate.', 0.20, 0.30, 0.50),
  muscleGain('Muscle gain', 'Extra protein to support strength and recovery.', 0.25, 0.35, 0.40),
  energyBoost('Energy boost', 'More grains for longer-lasting fuel.', 0.40, 0.20, 0.40);

  const DietaryGoal(this.label, this.description, this.grains, this.protein, this.vegetables);

  final String label;
  final String description;
  final double grains;
  final double protein;
  final double vegetables;
}

enum MealTime {
  breakfast('Breakfast', 'Start the day with steady energy.'),
  lunch('Lunch', 'A midday plate that keeps you going.'),
  dinner('Dinner', 'A lighter, satisfying evening balance.');

  const MealTime(this.label, this.hint);
  final String label;
  final String hint;
}

enum PortionSize {
  small('Small', 'Lighter portion', 0.82),
  medium('Medium', 'Standard portion', 1.0),
  large('Large', 'Hearty portion', 1.18);

  const PortionSize(this.label, this.subtitle, this.scale);
  final String label;
  final String subtitle;
  final double scale;
}

enum FoodGroup {
  vegetables('Vegetables', 'Fiber, vitamins, volume'),
  protein('Protein', 'Fullness and muscle support'),
  grains('Grains', 'Energy and satisfaction');

  const FoodGroup(this.label, this.benefit);
  final String label;
  final String benefit;
}

class PortionTarget {
  const PortionTarget({
    required this.goal,
    required this.mealTime,
    required this.portionSize,
    required this.vegetables,
    required this.protein,
    required this.grains,
  });

  final DietaryGoal goal;
  final MealTime mealTime;
  final PortionSize portionSize;
  final double vegetables;
  final double protein;
  final double grains;

  double get total => vegetables + protein + grains;

  double forGroup(FoodGroup group) {
    switch (group) {
      case FoodGroup.vegetables:
        return vegetables;
      case FoodGroup.protein:
        return protein;
      case FoodGroup.grains:
        return grains;
    }
  }

  String get balanceLabel {
    if ((vegetables - 0.5).abs() < 0.03 && (protein - 0.25).abs() < 0.03) {
      return 'Well balanced';
    }
    if (protein >= 0.35) return 'Protein-forward';
    if (grains >= 0.40) return 'Energy-forward';
    if (vegetables >= 0.50) return 'Veggie-forward';
    return 'Personalized balance';
  }

  String get summary {
    return '${(vegetables * 100).round()}% vegetables, '
        '${(protein * 100).round()}% protein, ${(grains * 100).round()}% grains';
  }

  PortionTarget withFractions({
    required double vegetablesShare,
    required double proteinShare,
    required double grainsShare,
  }) {
    return PortionTarget(
      goal: goal,
      mealTime: mealTime,
      portionSize: portionSize,
      vegetables: vegetablesShare,
      protein: proteinShare,
      grains: grainsShare,
    );
  }
}

class SavedPlate {
  const SavedPlate({
    required this.id,
    required this.name,
    required this.target,
    required this.foods,
    this.isPreset = false,
  });

  final String id;
  final String name;
  final PortionTarget target;
  final Map<FoodGroup, List<String>> foods;
  final bool isPreset;

  List<String> foodsFor(FoodGroup group) => foods[group] ?? const [];
}
