import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_state.dart';
import 'calming_audios.dart';
import 'games_page.dart';

class MoodTrackerScreen extends StatelessWidget {
  const MoodTrackerScreen({Key? key}) : super(key: key);

  final Map<String, Map<String, String>> _moodResponses = const {
    "Happy": {
      "quote": "Your joy lights up the world! Keep spreading positivity.",
      "prompt": "Want to celebrate with a fun game?",
      "action": "Play Game"
    },
    "Neutral": {
      "quote": "Every moment is a fresh beginning.",
      "prompt": "How about a relaxing activity?",
      "action": "Listen"
    },
    "Sad": {
      "quote": "It's okay to feel this way. You're not alone.",
      "prompt": "Would a distraction help?",
      "action": "Play Game"
    },
    "Angry": {
      "quote": "Breathe through it. This feeling will pass.",
      "prompt": "Try calming your mind with:",
      "action": "Play Game"
    },
    "Tired": {
      "quote": "Rest is not idleness. Be kind to yourself.",
      "prompt": "Some soothing sounds might help:",
      "action": "Listen"
    },
    "Calm": {
      "quote": "Peace begins with a smile. Keep this serenity.",
      "prompt": "Maintain your zen with:",
      "action": "Play Game"
    },
  };

  final List<String> _activities = const [
    "Cooked",
    "Read",
    "Family time",
    "Exercised",
    "Meditated",
    "Worked",
    "Studied",
    "Created",
    "Walked"
  ];

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final selectedMood = appState.selectedMood;
    final selectedActivities = appState.selectedActivities;

    void _toggleActivity(String activity) {
      final updated = [...selectedActivities];
      updated.contains(activity) 
          ? updated.remove(activity) 
          : updated.add(activity);
      appState.selectedActivities = updated;
    }

    void _selectMood(String mood) {
      appState.selectedMood = mood;
      appState.selectedActivities = [];
    }

    void _navigateToActivity() {
      if (selectedMood == null) return;
      
      final needsGame = ["Happy", "Sad", "Angry", "Calm"].contains(selectedMood);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => needsGame 
              ? const GamesPage() 
              : const CalmingAudiosPage(),
        ),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Header
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
            sliver: SliverToBoxAdapter(
              child: Text(
                "Track Your Mood",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0F4C4C),
                ),
              ),
            ),
          ),

          // Mood Selection
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverToBoxAdapter(
              child: Text(
                "How are you feeling today?",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final moods = _moodResponses.keys.toList();
                  final mood = moods[index];
                  final color = _getMoodColor(mood);
                  return _MoodCard(
                    emoji: _getMoodEmoji(mood),
                    label: mood,
                    color: color,
                    isSelected: selectedMood == mood,
                    onTap: () => _selectMood(mood),
                  );
                },
                childCount: _moodResponses.length,
              ),
            ),
          ),

          // Activities Section
          if (selectedMood != null) ...[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              sliver: SliverToBoxAdapter(
                child: Text(
                  "What did you do today?",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 120,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 2.5,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final activity = _activities[index];
                    return FilterChip(
                      label: Text(activity),
                      selected: selectedActivities.contains(activity),
                      onSelected: (_) => _toggleActivity(activity),
                      selectedColor: const Color(0xFF0F4C4C),
                      checkmarkColor: Colors.white,
                      labelStyle: TextStyle(
                        color: selectedActivities.contains(activity)
                            ? Colors.white
                            : Colors.black87,
                      ),
                    );
                  },
                  childCount: _activities.length,
                ),
              ),
            ),

            // Response Section
            SliverPadding(
              padding: const EdgeInsets.all(24),
              sliver: SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _moodResponses[selectedMood]!['quote']!,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontStyle: FontStyle.italic,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        _moodResponses[selectedMood]!['prompt']!,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _navigateToActivity,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0F4C4C),
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                _moodResponses[selectedMood]!['action']!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => _showAlternativeResponse(context, selectedMood),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                side: const BorderSide(color: Color(0xFF0F4C4C)),
                              ),
                              child: const Text(
                                'Not Now',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF0F4C4C),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showAlternativeResponse(BuildContext context, String mood) {
    final message = mood == "Happy"
        ? "Keep that beautiful smile! 😊"
        : "Remember, you're stronger than you think 💪";
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  String _getMoodEmoji(String mood) {
    switch (mood) {
      case "Happy": return "😄";
      case "Neutral": return "😐";
      case "Sad": return "😢";
      case "Angry": return "😡";
      case "Tired": return "😴";
      case "Calm": return "😌";
      default: return "😊";
    }
  }

  Color _getMoodColor(String mood) {
    switch (mood) {
      case "Happy": return Colors.amber[400]!;
      case "Neutral": return Colors.grey[400]!;
      case "Sad": return Colors.blue[400]!;
      case "Angry": return Colors.red[400]!;
      case "Tired": return Colors.purple[400]!;
      case "Calm": return Colors.green[400]!;
      default: return Colors.teal[400]!;
    }
  }
}

class _MoodCard extends StatelessWidget {
  final String emoji;
  final String label;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _MoodCard({
    required this.emoji,
    required this.label,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isSelected ? color : color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(16),
          border: isSelected
              ? Border.all(color: color.withOpacity(0.8), width: 2)
              : null,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 36),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}