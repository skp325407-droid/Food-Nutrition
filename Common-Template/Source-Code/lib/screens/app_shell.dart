import 'package:material_ui/material_ui.dart';

import '../models/plate_plan.dart';
import 'daily_balance_screen.dart';
import 'plate_screen.dart';
import 'saved_plans_screen.dart';
import 'tips_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;
  int _plateRevision = 0;
  SavedPlate? _loadedPlan;
  final Map<MealTime, SavedPlate> _dailyMeals = {};

  static const Map<FoodGroup, List<String>> _emptyFoods = {
    FoodGroup.vegetables: [],
    FoodGroup.protein: [],
    FoodGroup.grains: [],
  };

  static PortionTarget _presetTarget({
    required DietaryGoal goal,
    required MealTime mealTime,
    required PortionSize portionSize,
  }) {
    return PortionTarget(
      goal: goal,
      mealTime: mealTime,
      portionSize: portionSize,
      vegetables: goal.vegetables,
      protein: goal.protein,
      grains: goal.grains,
    );
  }

  final List<SavedPlate> _savedPlates = [
    SavedPlate(
      id: 'preset-balanced',
      name: 'Balanced • Lunch',
      target: _presetTarget(
        goal: DietaryGoal.balanced,
        mealTime: MealTime.lunch,
        portionSize: PortionSize.medium,
      ),
      foods: _emptyFoods,
      isPreset: true,
    ),
    SavedPlate(
      id: 'preset-weight-loss',
      name: 'Weight loss • Dinner',
      target: _presetTarget(
        goal: DietaryGoal.weightLoss,
        mealTime: MealTime.dinner,
        portionSize: PortionSize.small,
      ),
      foods: _emptyFoods,
      isPreset: true,
    ),
    SavedPlate(
      id: 'preset-muscle-gain',
      name: 'Muscle gain • Lunch',
      target: _presetTarget(
        goal: DietaryGoal.muscleGain,
        mealTime: MealTime.lunch,
        portionSize: PortionSize.large,
      ),
      foods: _emptyFoods,
      isPreset: true,
    ),
    SavedPlate(
      id: 'preset-energy',
      name: 'Energy boost • Breakfast',
      target: _presetTarget(
        goal: DietaryGoal.energyBoost,
        mealTime: MealTime.breakfast,
        portionSize: PortionSize.medium,
      ),
      foods: _emptyFoods,
      isPreset: true,
    ),
  ];

  void _savePlate(SavedPlate plate) {
    setState(() {
      _savedPlates.insert(0, plate);
    });
  }

  void _deletePlate(String id) {
    setState(() {
      _savedPlates.removeWhere((plate) => plate.id == id);
    });
  }

  void _loadPlate(SavedPlate plate) {
    setState(() {
      _loadedPlan = plate;
      _plateRevision++;
      _selectedIndex = 0;
    });
  }

  void _addToDay(SavedPlate plate) {
    setState(() {
      _dailyMeals[plate.target.mealTime] = plate;
    });
  }

  void _clearMeal(MealTime mealTime) {
    setState(() {
      _dailyMeals.remove(mealTime);
    });
  }

  void _buildMeal(MealTime mealTime) {
    _loadPlate(SavedPlate(
      id: 'slot-${mealTime.name}',
      name: '${mealTime.label} plate',
      target: _presetTarget(
        goal: DietaryGoal.balanced,
        mealTime: mealTime,
        portionSize: PortionSize.medium,
      ),
      foods: _emptyFoods,
      isPreset: true,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      PlateScreen(
        key: ValueKey<int>(_plateRevision),
        loadedPlan: _loadedPlan,
        onSavePlate: _savePlate,
        onAddToDay: _addToDay,
      ),
      SavedPlansScreen(
        savedPlates: _savedPlates,
        onLoadPlate: _loadPlate,
        onDeletePlate: _deletePlate,
      ),
      DailyBalanceScreen(
        dailyMeals: _dailyMeals,
        onClearMeal: _clearMeal,
        onBuildMeal: _buildMeal,
      ),
      const TipsScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.pie_chart_outlined),
            selectedIcon: Icon(Icons.pie_chart),
            label: 'Build Plate',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Saved Plans',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Daily Balance',
          ),
          NavigationDestination(
            icon: Icon(Icons.lightbulb_outline),
            selectedIcon: Icon(Icons.lightbulb),
            label: 'Tips',
          ),
        ],
      ),
    );
  }
}
