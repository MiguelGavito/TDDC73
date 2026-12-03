
import 'package:flutter/material.dart';

class FilterSection extends StatelessWidget {
  final String selectedLanguage;
  final String selectedPeriod;

  final ValueChanged<String> onLanguageChanged;
  final ValueChanged<String> onPeriodChanged;

  const FilterSection({
    super.key,
    required this.selectedLanguage,
    required this.selectedPeriod,
    required this.onLanguageChanged,
    required this.onPeriodChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: selectedLanguage,
                  decoration: const InputDecoration(
                    labelText: 'Language',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'python',
                      child: Text('Python'),
                    ),
                    DropdownMenuItem(
                      value: 'dart',
                      child: Text('Dart'),
                    ),
                    DropdownMenuItem(
                      value: 'javascript',
                      child: Text('JavaScript'),
                    ),
                    DropdownMenuItem(
                      value: 'java',
                      child: Text('Java'),
                    ),
                    DropdownMenuItem(
                      value: 'rust',
                      child: Text('Rust'),
                    ),
                    DropdownMenuItem(
                      value: 'c',
                      child: Text('C'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      onLanguageChanged(value);
                    }
                  },
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: DropdownButtonFormField<String>(
                  value: selectedPeriod,
                  decoration: const InputDecoration(
                    labelText: 'Period',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'day',
                      child: Text('Today'),
                    ),
                    DropdownMenuItem(
                      value: 'week',
                      child: Text('This week'),
                    ),
                    DropdownMenuItem(
                      value: 'month',
                      child: Text('This month'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      onPeriodChanged(value);
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

