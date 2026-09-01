import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/services/local_storage_service.dart';
import '../../../core/utils/calorie_calculator.dart';
import '../setup_provider.dart';

class AnalyzingScreen extends StatefulWidget {
  const AnalyzingScreen({super.key});

  @override
  State<AnalyzingScreen> createState() => _AnalyzingScreenState();
}

class _AnalyzingScreenState extends State<AnalyzingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3), // 3 seconds to complete
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller)
      ..addListener(() {
        setState(() {});
      })
      ..addStatusListener((status) async {
        if (status == AnimationStatus.completed) {
          final provider = Provider.of<SetupProvider>(context, listen: false);
          
          // Calculate user's age
          final now = DateTime.now();
          int age = now.year - provider.birthday.year;
          if (now.month < provider.birthday.month || 
              (now.month == provider.birthday.month && now.day < provider.birthday.day)) {
            age--;
          }

          // Calculate targets
          final targets = CalorieCalculator.calculateTargets(
            gender: provider.gender,
            weightKg: provider.weightKg,
            heightCm: provider.heightCm,
            ageYears: age,
            activityLevel: provider.activityLevel,
            goalPreference: provider.goalPreference,
          );
          
          await Future.wait([
            LocalStorageService.setString('name', provider.name),
            LocalStorageService.setString('gender', provider.gender),
            LocalStorageService.setString('birthday', provider.birthday.toIso8601String()),
            LocalStorageService.setInt('heightCm', provider.heightCm),
            LocalStorageService.setInt('weightKg', provider.weightKg),
            LocalStorageService.setInt('targetWeightKg', provider.targetWeightKg),
            LocalStorageService.setString('goalPreference', provider.goalPreference),
            LocalStorageService.setString('activityLevel', provider.activityLevel),
            LocalStorageService.setString('dietType', provider.dietType),
            LocalStorageService.setDouble('bmr', targets.bmr),
            LocalStorageService.setDouble('tdee', targets.tdee),
            LocalStorageService.setInt('dailyCalories', targets.dailyCalories),
            LocalStorageService.setInt('carbsGrams', targets.carbsGrams),
            LocalStorageService.setInt('proteinGrams', targets.proteinGrams),
            LocalStorageService.setInt('fatGrams', targets.fatGrams),
            LocalStorageService.setBool('isSetupComplete', true),
          ]);
          
          if (mounted) {
            context.go('/home');
          }
        }
      });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () {
              context.go('/');
            },
          ),
        ),
        const SizedBox(height: 32),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 48.0),
          child: Text(
            'Personalizing your Nutrio experience...',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
        ),
        const Spacer(),
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 200,
              height: 200,
              child: CircularProgressIndicator(
                value: _animation.value,
                backgroundColor: Colors.grey[200],
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF88C946),
                ),
                strokeWidth: 12,
                strokeCap: StrokeCap.round,
              ),
            ),
            Text(
              '${(_animation.value * 100).toInt()}%',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const Spacer(),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 48.0),
          child: Text(
            "Hang tight! We're crafting a personalized plan just for you.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ),
        const SizedBox(height: 48),
      ],
    );
  }
}
