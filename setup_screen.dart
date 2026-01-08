import 'package:flutter/material.dart';

import 'home_screen.dart';

class SetupScreen extends StatefulWidget {
  final String userEmail;
  
  const SetupScreen({super.key, required this.userEmail});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _ageController = TextEditingController();
  
  String? _gender;
  final List<String> _selectedHabits = [];
  bool _isLoading = false;

  final List<String> _habits = [
    'Better Sleep',
    'More Exercise',
    'Healthy Eating',
    'Stress Reduction',
    'Mindfulness',
    'Social Connections'
  ];

  void _completeSetup() {
    if (_formKey.currentState!.validate() && _gender != null && _selectedHabits.isNotEmpty) {
      setState(() => _isLoading = true);
      
      // Simulate saving data
      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _gender == null 
              ? 'Please select your gender' 
              : 'Please select at least one habit',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                
                // Header
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome to Serenity Steps',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF0F4C4C),
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Let\'s personalize your experience',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 40),
                
                // Age Input
                TextFormField(
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                  decoration: _inputDecoration('Your Age', Icons.calendar_today),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Please enter your age';
                    final age = int.tryParse(value);
                    if (age == null || age <= 0 || age > 120) {
                      return 'Please enter a valid age';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 20),
                
                // Gender Selector
                DropdownButtonFormField<String>(
                  value: _gender,
                  decoration: _inputDecoration('Gender', Icons.person_outline),
                  items: ['Male', 'Female', 'Other', 'Prefer not to say']
                      .map((gender) => DropdownMenuItem(
                            value: gender,
                            child: Text(gender),
                          ))
                      .toList(),
                  onChanged: (value) => setState(() => _gender = value),
                  validator: (value) => value == null ? 'Please select your gender' : null,
                ),
                
                const SizedBox(height: 32),
                
                // Habit Selection
                Text(
                  'What would you like to focus on?',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0F4C4C),
                      ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Select all that apply',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                
                const SizedBox(height: 16),
                
                // Habit Chips
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _habits.map((habit) {
                    final isSelected = _selectedHabits.contains(habit);
                    return FilterChip(
                      label: Text(habit),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedHabits.add(habit);
                          } else {
                            _selectedHabits.remove(habit);
                          }
                        });
                      },
                      selectedColor: const Color(0xFF0F4C4C),
                      checkmarkColor: Colors.white,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : const Color(0xFF0F4C4C),
                      ),
                    );
                  }).toList(),
                ),
                
                const SizedBox(height: 40),
                
                // Complete Setup Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _completeSetup,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F4C4C),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Complete Setup',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: const Color(0xFF0F4C4C)),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      filled: true,
      fillColor: Colors.white,
    );
  }
}