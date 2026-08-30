import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scroll_datetime_picker/scroll_datetime_picker.dart';
import 'package:intl/intl.dart';
import '../setup_provider.dart';

class BirthdayPage extends StatelessWidget {
  const BirthdayPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SetupProvider>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          const Text(
            "When is your birthday?",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "This helps us calculate your daily caloric needs.",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 48),
          Expanded(
            child: ScrollDateTimePicker(
              itemExtent: 54,
              infiniteScroll: true,
              dateOption: DateTimePickerOption(
                dateFormat: DateFormat('yyyy MMM dd'),
                minDate: DateTime(1920),
                maxDate: DateTime.now(),
                initialDate: provider.birthday,
              ),
              onChange: (datetime) {
                provider.updateBirthday(datetime);
              },
            ),
          ),
        ],
      ),
    );
  }
}
