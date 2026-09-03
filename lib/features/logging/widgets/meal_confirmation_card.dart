import 'package:flutter/material.dart';
import '../models/food_entry.dart';

class MealConfirmationCard extends StatefulWidget {
  final Map<String, dynamic> aiData;
  final VoidCallback onCancel;
  final Function(FoodEntry) onConfirm;

  const MealConfirmationCard({
    super.key,
    required this.aiData,
    required this.onCancel,
    required this.onConfirm,
  });

  @override
  State<MealConfirmationCard> createState() => _MealConfirmationCardState();
}

class _MealConfirmationCardState extends State<MealConfirmationCard> {
  late TextEditingController _nameController;
  late TextEditingController _caloriesController;
  late TextEditingController _proteinController;
  late TextEditingController _carbsController;
  late TextEditingController _fatController;
  late String _mealType;

  final List<String> _mealTypes = ['Breakfast', 'Lunch', 'Dinner', 'Snack'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.aiData['food_name']?.toString() ?? '');
    _caloriesController = TextEditingController(text: widget.aiData['calories']?.toString() ?? '0');
    _proteinController = TextEditingController(text: widget.aiData['protein_g']?.toString() ?? '0');
    _carbsController = TextEditingController(text: widget.aiData['carbs_g']?.toString() ?? '0');
    _fatController = TextEditingController(text: widget.aiData['fat_g']?.toString() ?? '0');
    
    final aiMealType = widget.aiData['meal_type']?.toString();
    if (aiMealType != null && _mealTypes.contains(aiMealType)) {
      _mealType = aiMealType;
    } else {
      _mealType = 'Snack';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    super.dispose();
  }

  void _handleConfirm() {
    final entry = FoodEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      foodName: _nameController.text.trim(),
      calories: int.tryParse(_caloriesController.text) ?? 0,
      proteinG: double.tryParse(_proteinController.text) ?? 0.0,
      carbsG: double.tryParse(_carbsController.text) ?? 0.0,
      fatG: double.tryParse(_fatController.text) ?? 0.0,
      servingSize: widget.aiData['serving_size']?.toString() ?? '',
      mealType: _mealType,
      timestamp: DateTime.now(),
    );
    widget.onConfirm(entry);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Confirm Meal',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Food Name', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _caloriesController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Calories (kcal)', border: OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _mealType,
                  decoration: const InputDecoration(labelText: 'Meal Type', border: OutlineInputBorder()),
                  items: _mealTypes.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _mealType = val);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _proteinController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Protein (g)', border: OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _carbsController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Carbs (g)', border: OutlineInputBorder()),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _fatController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Fat (g)', border: OutlineInputBorder()),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: widget.onCancel,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FilledButton(
                  onPressed: _handleConfirm,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: const Color(0xFF93C93E), // Primary green
                  ),
                  child: const Text('Confirm & Log'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
