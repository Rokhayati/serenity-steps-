import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_state.dart';
import 'calming_audios.dart';
import 'clinics_page.dart';
import 'eco_habit_tracker.dart';
import 'games_page.dart';
import 'mood_tracker.dart';
import 'settings_screen.dart';
import 'stats_screen.dart';
import 'wellness_tips.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    MoodTrackerScreen(),
    EcoHabitTrackerScreen(),
    ClinicsPage(),
    StatsScreen(),
    SettingsScreen(),
    CalmingAudiosPage(),
    GamesPage(),
    WellnessTipsScreen(),
  ];

  final List<String> _pageTitles = [
    'Mood Tracker',
    'Eco Habits',
    'Clinics',
    'Statistics',
    'Settings',
    'Calming Audios',
    'Relaxation Games',
    'Wellness Tips',
  ];

  final Color _tealDark = const Color(0xFF0F4C4C);
  final Color _tealLight = const Color(0xFFE8F5F4);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final appState = context.read<AppState>();
      if (appState.userName == null) {
        _askUserName();
      }
    });
  }

  Future<void> _askUserName() async {
    final appState = context.read<AppState>();
    final nameInput = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('How should we call you?'),
        content: TextField(
          decoration: const InputDecoration(
            hintText: "Enter your name",
            border: OutlineInputBorder(),
          ),
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              Navigator.pop(context, value.trim());
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Skip'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _tealDark,
            ),
            onPressed: () {
              final text = (context as Element)
                  .findAncestorWidgetOfExactType<TextField>()
                  ?.controller?.text
                  .trim();
              if (text?.isNotEmpty ?? false) {
                Navigator.pop(context, text);
              }
            },
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (nameInput != null && nameInput.isNotEmpty) {
      appState.userName = nameInput;
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final userName = appState.userName;

    return Scaffold(
      backgroundColor: _tealLight,
      body: Column(
        children: [
          // Header with background image
          Container(
            height: 180,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/home.jpg'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Stack(
              children: [
                // AppBar content
                Positioned(
                  top: MediaQuery.of(context).padding.top,
                  left: 0,
                  right: 0,
                  child: AppBar(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    title: Text(
                      userName != null ? 'Hi, $userName!' : 'Welcome!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 10,
                            color: Colors.black.withOpacity(0.5),
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                    ),
                    centerTitle: true,
                    actions: [
                      IconButton(
                        icon: const Icon(Icons.language, color: Colors.white),
                        onPressed: _showLanguageDialog,
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _onProfileIconTap,
                        child: const CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.white24,
                          child: Icon(Icons.person, color: Colors.white, size: 20),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Horizontal Tab Bar
          Container(
            height: 60,
            decoration: BoxDecoration(
              color: _tealDark,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _pages.length,
              itemBuilder: (context, index) => _buildTabItem(index),
            ),
          ),
          // Main Content Area
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: child,
              ),
              child: _pages[_selectedIndex],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(int index) {
    final isSelected = _selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: isSelected ? Colors.white : Colors.white70,
          backgroundColor: isSelected ? _tealDark.withAlpha(77) : Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        onPressed: () => setState(() => _selectedIndex = index),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getIconForIndex(index),
              size: 20,
              color: isSelected ? Colors.white : Colors.white70,
            ),
            const SizedBox(width: 8),
            Text(
              _pageTitles[index],
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForIndex(int index) {
    switch (index) {
      case 0: return Icons.mood;
      case 1: return Icons.eco;
      case 2: return Icons.local_hospital;
      case 3: return Icons.insights;
      case 4: return Icons.settings;
      case 5: return Icons.audiotrack;
      case 6: return Icons.games;
      case 7: return Icons.health_and_safety;
      default: return Icons.help;
    }
  }

  void _showLanguageDialog() {
    final appState = context.read<AppState>();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Select Language"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageTile(appState, 'English'),
            _buildLanguageTile(appState, 'Arabic'),
            _buildLanguageTile(appState, 'French'),
          ],
        ),
      ),
    );
  }

  ListTile _buildLanguageTile(AppState appState, String language) {
    return ListTile(
      title: Text(language),
      trailing: appState.selectedLanguage == language
          ? const Icon(Icons.check, color: Colors.green)
          : null,
      onTap: () {
        appState.selectedLanguage = language;
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Language changed to $language')),
        );
      },
    );
  }

  void _onProfileIconTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile picture update coming soon!')),
    );
  }
}