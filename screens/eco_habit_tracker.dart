import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_state.dart';

class EcoHabitTrackerScreen extends StatelessWidget {
  const EcoHabitTrackerScreen({Key? key}) : super(key: key);

  final List<String> ecoHabits = const [
    "Reusable bags",
    "Bike or walk",
    "Save water",
    "Reduce plastic",
    "Compost waste",
    "Turn off lights",
    "Public transport",
    "Recycle properly",
  ];

  final List<Map<String, dynamic>> digitalSustainabilityTips = const [
    {
      "title": "E-Waste Management",
      "icon": Icons.recycling,
      "description": "Avoid throwing away electronics; reuse or recycle them.",
      "tasks": [
        "Donate old devices",
        "Use one device until it's fully obsolete",
        "Find local e-waste recycling centers"
      ]
    },
    {
      "title": "Energy Consumption",
      "icon": Icons.bolt,
      "description": "Reduce electricity use by managing screen time and unplugging.",
      "tasks": [
        "Turn off devices when not in use",
        "Use dark mode",
        "Lower screen brightness"
      ]
    },
    {
      "title": "Digital Footprint",
      "icon": Icons.cloud,
      "description": "Every photo, email, or search consumes cloud storage and energy.",
      "tasks": [
        "Delete unnecessary files and apps",
        "Unsubscribe from unread newsletters",
        "Limit video autoplay on social media"
      ]
    },
    {
      "title": "Responsible Internet Use",
      "icon": Icons.public,
      "description": "Using digital tools responsibly helps lower unnecessary server loads.",
      "tasks": [
        "Reduce online search spam",
        "Avoid overuse of streaming",
        "Use eco-friendly search engines"
      ]
    }
  ];

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final selectedHabits = appState.ecoHabits;

    void toggleHabit(String habit) {
      if (selectedHabits.contains(habit)) {
        appState.removeEcoHabit(habit);
      } else {
        appState.addEcoHabit(habit);
      }
      appState.showEcoThankYou = false;
    }

    void onSave() {
      if (selectedHabits.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select at least one habit')),
        );
        return;
      }
      appState.showEcoThankYou = true;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Digital Sustainability Section
          _buildDigitalSustainabilityCard(context),
          const SizedBox(height: 24),

          // Digital Tips Section
          Text(
            "Digital Sustainability Tips",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.teal[700],
                ),
          ),
          const SizedBox(height: 8),
          Text(
            "Learn how to reduce your digital environmental impact:",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          ...digitalSustainabilityTips.map((tip) => _buildTipExpansionTile(tip)).toList(),
          const SizedBox(height: 24),

          // Original Habit Tracker Section
          Text(
            "Your Sustainable Habits",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.teal[700],
                ),
          ),
          const SizedBox(height: 8),
          Text(
            "Select habits to track this week:",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),

          // Habit Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 3.2,
            children: ecoHabits.map((habit) {
              final isSelected = selectedHabits.contains(habit);
              return _buildHabitCard(
                context,
                habit: habit,
                isSelected: isSelected,
                onTap: () => toggleHabit(habit),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          // Save Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onSave,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Save Habits',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Thank You Message
          if (appState.showEcoThankYou)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.teal[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.teal[100]!),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.eco,
                    color: Colors.teal[400],
                    size: 40,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Great eco-choices!',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.teal[800],
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You\'re helping make the planet greener with ${selectedHabits.length} habit(s)',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF0F4C4C),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Small digital choices can have a big environmental impact 🌍',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDigitalSustainabilityCard(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: const Icon(Icons.lightbulb_outline, size: 32, color: Colors.teal),
        title: Text(
          "What is Digital Sustainability?",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.teal[800],
              ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              'Digital Sustainability means reducing the environmental impact of digital technology. '
              'This includes responsible device use, data storage, energy-efficient practices, '
              'and proper disposal of electronic waste.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipExpansionTile(Map<String, dynamic> tip) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      child: ExpansionTile(
        leading: Icon(tip['icon'], color: Colors.teal),
        title: Text(
          tip['title'],
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              tip['description'],
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
          ),
          ...(tip['tasks'] as List<String>).map((task) => _buildTaskItem(task)).toList(),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildTaskItem(String task) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Icon(Icons.check_circle_outline, size: 16, color: Colors.teal),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              task,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHabitCard(
    BuildContext context, {
    required String habit,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: isSelected ? 3 : 1,
      color: isSelected ? Colors.teal[50] : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? Colors.teal[300]! : Colors.grey[200]!,
          width: 1.5,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Row(
            children: [
              Icon(
                isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                color: isSelected ? Colors.teal : Colors.grey,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  habit,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    color: isSelected ? Colors.teal[800] : Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}