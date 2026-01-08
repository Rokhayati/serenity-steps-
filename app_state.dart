import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppState extends ChangeNotifier {
  // User Profile
  String? _userName;
  String? get userName => _userName;
  set userName(String? name) {
    _userName = name;
    notifyListeners();
  }

  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;
  set isDarkMode(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }

  String _selectedLanguage = 'English';
  String get selectedLanguage => _selectedLanguage;
  set selectedLanguage(String lang) {
    if (_selectedLanguage != lang) {
      _selectedLanguage = lang;
      notifyListeners();
    }
  }

  // Localization
  bool get isRTL => _selectedLanguage.toLowerCase() == 'arabic';
  Locale get currentLocale {
    switch (_selectedLanguage.toLowerCase()) {
      case 'french':
        return const Locale('fr');
      case 'arabic':
        return const Locale('ar');
      default:
        return const Locale('en');
    }
  }

  // Settings
  bool _notificationsEnabled = true;
  bool get notificationsEnabled => _notificationsEnabled;
  set notificationsEnabled(bool value) {
    _notificationsEnabled = value;
    notifyListeners();
  }

  // Mood Tracking
  List<Map<String, dynamic>> _moodHistory = [];
  List<Map<String, dynamic>> get moodHistory => _moodHistory;

  void addMoodEntry(String mood, [List<String>? activities, String? note]) {
    _moodHistory.add({
      'date': DateFormat('yyyy-MM-dd').format(DateTime.now()),
      'day': DateFormat('EEEE').format(DateTime.now()),
      'mood': mood,
      'activities': activities ?? [],
      'note': note,
      'timestamp': DateTime.now(),
    });
    notifyListeners();
  }

  String? _selectedMood;
  String? get selectedMood => _selectedMood;
  set selectedMood(String? mood) {
    _selectedMood = mood;
    notifyListeners();
  }

  List<String> _selectedActivities = [];
  List<String> get selectedActivities => _selectedActivities;
  set selectedActivities(List<String> activities) {
    _selectedActivities = activities;
    notifyListeners();
  }

  // Eco Habits
  List<String> _ecoHabits = [];
  List<String> get ecoHabits => _ecoHabits;

  void addEcoHabit(String habit) {
    if (!_ecoHabits.contains(habit)) {
      _ecoHabits.add(habit);
      notifyListeners();
    }
  }

  void removeEcoHabit(String habit) {
    _ecoHabits.remove(habit);
    notifyListeners();
  }

  bool _showEcoThankYou = false;
  bool get showEcoThankYou => _showEcoThankYou;
  set showEcoThankYou(bool value) {
    _showEcoThankYou = value;
    notifyListeners();
  }

  // Activity Tracking
  int _gamesPlayed = 0;
  int get gamesPlayed => _gamesPlayed;
  void incrementGamesPlayed() {
    _gamesPlayed++;
    notifyListeners();
  }

  int _audioSessions = 0;
  int get audioSessions => _audioSessions;
  void incrementAudioSessions() {
    _audioSessions++;
    notifyListeners();
  }

  // Game Statistics
  final Map<String, int> _gameStats = {
    'memory': 0,
    'sudoku': 0,
    'tictactoe': 0,
    'wordsearch': 0,
  };

  int get memoryWins => _gameStats['memory'] ?? 0;
  int get sudokuWins => _gameStats['sudoku'] ?? 0;
  int get tictactoeWins => _gameStats['tictactoe'] ?? 0;
  int get wordsearchWins => _gameStats['wordsearch'] ?? 0;

  void incrementGameWin(String gameType) {
    if (_gameStats.containsKey(gameType)) {
      _gameStats[gameType] = (_gameStats[gameType] ?? 0) + 1;
      incrementGamesPlayed(); // Also increment general games played
      notifyListeners();
    }
  }

  // Game Preferences
  int _memoryDifficulty = 1; // 1-3 (easy-medium-hard)
  int get memoryDifficulty => _memoryDifficulty;
  set memoryDifficulty(int level) {
    if (level >= 1 && level <= 3) {
      _memoryDifficulty = level;
      notifyListeners();
    }
  }

  int _sudokuDifficulty = 1; // 1-3 (easy-medium-hard)
  int get sudokuDifficulty => _sudokuDifficulty;
  set sudokuDifficulty(int level) {
    if (level >= 1 && level <= 3) {
      _sudokuDifficulty = level;
      notifyListeners();
    }
  }

  // Doctor Connection
  String? _connectedDoctorId;
  String? get connectedDoctorId => _connectedDoctorId;
  set connectedDoctorId(String? id) {
    _connectedDoctorId = id;
    notifyListeners();
  }

  List<Map<String, dynamic>> _appointments = [];
  List<Map<String, dynamic>> get appointments => _appointments;
  void addAppointment(Map<String, dynamic> appointment) {
    _appointments.add(appointment);
    notifyListeners();
  }

  // Helper Methods
  List<Map<String, dynamic>> getWeeklyMoodData() {
    final now = DateTime.now();
    final weekStart = now.subtract(const Duration(days: 7));
    return _moodHistory.where((entry) {
      final date = entry['timestamp'] as DateTime;
      return date.isAfter(weekStart);
    }).toList();
  }

  // Game-related helper methods
  List<String> getMemoryGameEmojis() {
    switch (_memoryDifficulty) {
      case 1:
        return ['🐶', '🐱', '🐭', '🐹']; // 4 pairs (8 cards)
      case 2:
        return ['🐶', '🐱', '🐭', '🐹', '🐰', '🦊']; // 6 pairs (12 cards)
      case 3:
        return ['🐶', '🐱', '🐭', '🐹', '🐰', '🦊', '🐻', '🐼']; // 8 pairs (16 cards)
      default:
        return ['🐶', '🐱', '🐭', '🐹'];
    }
  }

  // Initialize with some sample data for testing
  void initializeSampleData() {
    final now = DateTime.now();
    final moods = ['Happy', 'Good', 'Neutral', 'Sad', 'Angry'];
    
    for (int i = 0; i < 7; i++) {
      final date = now.subtract(Duration(days: i));
      addMoodEntry(
        moods[i % moods.length],
        ['Activity ${i + 1}'],
        'Sample note ${i + 1}',
      );
      _moodHistory.last['timestamp'] = date;
    }
    
    _gamesPlayed = 8;
    _audioSessions = 12;
    _ecoHabits = ['Reusable bags', 'Bike or walk', 'Save water'];
    _notificationsEnabled = true;
    _gameStats.addAll({
      'memory': 2,
      'sudoku': 1,
      'tictactoe': 3,
      'wordsearch': 0,
    });
  }

  // Reset all data (for testing/logout)
  void reset() {
    _userName = null;
    _isDarkMode = false;
    _selectedLanguage = 'English';
    _notificationsEnabled = true;
    _moodHistory = [];
    _selectedMood = null;
    _selectedActivities = [];
    _ecoHabits = [];
    _showEcoThankYou = false;
    _gamesPlayed = 0;
    _audioSessions = 0;
    _gameStats.clear();
    _memoryDifficulty = 1;
    _sudokuDifficulty = 1;
    _connectedDoctorId = null;
    _appointments = [];
    notifyListeners();
  }
}