import 'package:flutter/material.dart';


class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample data for demonstration
    final sampleMoodData = [
      {'day': 'Mon', 'mood': 4}, // Happy
      {'day': 'Tue', 'mood': 3}, // Neutral
      {'day': 'Wed', 'mood': 2}, // Sad
      {'day': 'Thu', 'mood': 5}, // Very Happy
      {'day': 'Fri', 'mood': 3}, // Neutral
      {'day': 'Sat', 'mood': 4}, // Happy
      {'day': 'Sun', 'mood': 1}, // Angry
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F9F9),
      appBar: AppBar(
        title: const Text('Weekly Insights'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0F4C4C),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Mood Overview Card
            _buildMoodOverviewCard(sampleMoodData),
            const SizedBox(height: 16),
            
            // Mood Chart
            _buildMoodChart(sampleMoodData),
            const SizedBox(height: 16),
            
            // Activity Stats Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 1.2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _buildStatCard(
                  icon: Icons.mood,
                  title: 'Best Mood',
                  value: 'Thu',
                  color: Colors.green,
                ),
                _buildStatCard(
                  icon: Icons.mood_bad,
                  title: 'Worst Mood',
                  value: 'Sun',
                  color: Colors.red,
                ),
                _buildStatCard(
                  icon: Icons.eco,
                  title: 'Eco Actions',
                  value: '12',
                  color: Colors.teal,
                ),
                _buildStatCard(
                  icon: Icons.games,
                  title: 'Games Played',
                  value: '5',
                  color: Colors.purple,
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Weekly Summary
            _buildWeeklySummaryCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodOverviewCard(List<Map<String, dynamic>> moodData) {
    // Calculate average mood
    final avgMood = moodData.map((e) => e['mood'] as int).reduce((a, b) => a + b) / moodData.length;
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Mood Overview',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5F4),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'This Week',
                    style: TextStyle(
                      color: Color(0xFF0F4C4C),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMoodIndicator('Average', _getMoodLabel(avgMood), Colors.blue),
                _buildMoodIndicator('Highest', 'Happy', Colors.green),
                _buildMoodIndicator('Lowest', 'Angry', Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodIndicator(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildMoodChart(List<Map<String, dynamic>> moodData) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Daily Mood Trend',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: moodData.length,
                itemBuilder: (context, index) {
                  final day = moodData[index]['day'] as String;
                  final moodValue = moodData[index]['mood'] as int;
                  final moodHeight = moodValue * 30.0;
                  final moodColor = _getMoodColor(moodValue);
                  
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 24,
                          height: moodHeight,
                          decoration: BoxDecoration(
                            color: moodColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(day),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklySummaryCard() {
    return Card(
      elevation: 2,
      color: const Color(0xFF0F4C4C),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Weekly Summary',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'You tracked your mood 7 days this week with an average of "Good" mood. '
              'Your most active day was Thursday.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Divider(color: Colors.white24),
            const SizedBox(height: 8),
            Text(
              'Keep up the good work!',
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: Colors.green[200],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getMoodColor(int moodValue) {
    switch (moodValue) {
      case 1: return Colors.red;       // Angry
      case 2: return Colors.blue;      // Sad
      case 3: return Colors.grey;      // Neutral
      case 4: return Colors.green;     // Happy
      case 5: return Colors.yellow;    // Very Happy
      default: return Colors.grey;
    }
  }

  String _getMoodLabel(double moodValue) {
    if (moodValue >= 4.5) return 'Excellent';
    if (moodValue >= 3.5) return 'Good';
    if (moodValue >= 2.5) return 'Neutral';
    if (moodValue >= 1.5) return 'Low';
    return 'Difficult';
  }
}