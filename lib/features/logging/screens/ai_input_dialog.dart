import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/services/firebase_ai_service.dart';
import '../../tracker/providers/tracker_provider.dart';
import '../widgets/meal_confirmation_card.dart';

class AIInputDialog extends StatefulWidget {
  const AIInputDialog({super.key});

  @override
  State<AIInputDialog> createState() => _AIInputDialogState();
}

class _AIInputDialogState extends State<AIInputDialog>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _textController = TextEditingController();

  final FirebaseAiService _aiService = FirebaseAiService();
  final ImagePicker _picker = ImagePicker();

  bool _isLoading = false;
  File? _selectedImage;
  Map<String, dynamic>? _aiResponse;

  final List<String> _quickSuggestions = [
    '🥣 Oatmeal with honey & banana',
    '🥗 Grilled chicken salad with olive oil',
    '🍳 2 scrambled eggs & 1 brown toast',
    '🥪 Turkey breast sandwich',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _textController.dispose();
    super.dispose();
  }

  Future<void> _analyzeMeal() async {
    final isTextTab = _tabController.index == 0;

    setState(() => _isLoading = true);
    
    Map<String, dynamic>? result;
    
    if (isTextTab) {
      final text = _textController.text.trim();
      if (text.isEmpty) {
        setState(() => _isLoading = false);
        return;
      }
      result = await _aiService.analyzeTextPrompt(text);
    } else {
      if (_selectedImage == null) {
        setState(() => _isLoading = false);
        return;
      }
      result = await _aiService.analyzeImageFile(_selectedImage!);
    }

    setState(() {
      _isLoading = false;
      if (result != null) {
        _aiResponse = result;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to analyze meal. Please try again.')),
        );
      }
    });
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
        _aiResponse = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    if (_aiResponse != null) {
      return Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: MealConfirmationCard(
          aiData: _aiResponse!,
          onCancel: () => setState(() => _aiResponse = null),
          onConfirm: (foodEntry) {
            context.read<TrackerProvider>().addMeal(foodEntry);
            Navigator.pop(context, foodEntry);
          },
        ),
      );
    }

    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 60),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 12,
            bottom: bottomInset + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Drag Handle
              Center(
                child: Container(
                  width: 44,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Log Meal with AI',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textDark,
                            ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Describe your meal or snap a photo',
                        style: TextStyle(fontSize: 13, color: AppTheme.textLight),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: AppTheme.textLight),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Tab Bar Switcher
              Container(
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  labelColor: AppTheme.primaryGreen,
                  unselectedLabelColor: AppTheme.textLight,
                  labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  tabs: const [
                    Tab(
                      icon: Icon(Icons.edit_note_rounded, size: 18),
                      text: 'Text Prompt',
                    ),
                    Tab(
                      icon: Icon(Icons.camera_alt_outlined, size: 18),
                      text: 'Meal Photo',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Tab Views
              SizedBox(
                height: 210,
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildTextPromptTab(),
                    _buildPhotoPromptTab(),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Analyze Button
              SizedBox(
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _isLoading ? null : _analyzeMeal,
                  icon: const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                  label: const Text(
                    'Analyze Meal with AI',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryGreen,
                    disabledBackgroundColor: Colors.grey.shade400,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_isLoading)
          Positioned.fill(
            child: Container(
              margin: const EdgeInsets.only(top: 60),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.7),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: const Center(
                child: CircularProgressIndicator(color: AppTheme.primaryGreen),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTextPromptTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _textController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'e.g. 2 boiled eggs, a slice of whole wheat toast, and a cup of black coffee',
            hintStyle: const TextStyle(color: AppTheme.textLight, fontSize: 13),
            filled: true,
            fillColor: Colors.grey[50],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppTheme.primaryGreen, width: 1.5),
            ),
            contentPadding: const EdgeInsets.all(14),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Quick suggestions:',
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.textLight),
        ),
        const SizedBox(height: 6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _quickSuggestions.map((suggestion) {
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ActionChip(
                  label: Text(suggestion, style: const TextStyle(fontSize: 11)),
                  backgroundColor: Colors.grey[100],
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  onPressed: () {
                    _textController.text = suggestion.substring(2).trim();
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildPhotoPromptTab() {
    if (_selectedImage != null) {
      return Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(_selectedImage!, fit: BoxFit.cover),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              style: IconButton.styleFrom(backgroundColor: Colors.black54),
              onPressed: () => setState(() => _selectedImage = null),
            ),
          ),
        ],
      );
    }
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () => _pickImage(ImageSource.camera),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 28),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.photo_camera_rounded, size: 40, color: AppTheme.primaryGreen),
                  SizedBox(height: 8),
                  Text(
                    'Take Photo',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppTheme.textDark,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text('Use camera', style: TextStyle(fontSize: 11, color: AppTheme.textLight)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: InkWell(
            onTap: () => _pickImage(ImageSource.gallery),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 28),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.photo_library_rounded, size: 40, color: Colors.blueAccent),
                  SizedBox(height: 8),
                  Text(
                    'Choose Photo',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppTheme.textDark,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text('From gallery', style: TextStyle(fontSize: 11, color: AppTheme.textLight)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
