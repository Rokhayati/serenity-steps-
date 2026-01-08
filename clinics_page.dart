import 'package:flutter/material.dart';

class ClinicsPage extends StatelessWidget {
  const ClinicsPage({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> clinics = const [
    {
      'name': 'Green Valley Clinic',
      'image': 'assets/clinics/green_valley.jpg',
      'rating': 4.7,
      'distance': '1.2 km',
      'departments': [
        {
          'name': 'Psychology',
          'doctors': [
            {
              'name': 'Dr. Amina Farah',
              'image': 'assets/doctors/amina_farah.jpg',
              'specialty': 'Clinical Psychologist',
              'availability': ['Mon', 'Wed', 'Fri'],
              'times': ['09:00 AM', '11:00 AM', '02:00 PM', '04:00 PM']
            },
            {
              'name': 'Dr. Omar Khalid',
              'image': 'assets/doctors/omar_khalid.jpg',
              'specialty': 'Child Psychologist',
              'availability': ['Tue', 'Thu', 'Sat'],
              'times': ['10:00 AM', '01:00 PM', '03:00 PM']
            },
          ],
        },
        {
          'name': 'Psychiatry',
          'doctors': [
            {
              'name': 'Dr. Sara Ali',
              'image': 'assets/doctors/sara_ali.jpg',
              'specialty': 'Psychiatrist',
              'availability': ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'],
              'times': ['08:00 AM', '12:00 PM', '05:00 PM']
            },
          ],
        },
      ],
    },
    {
      'name': 'Blue Horizon Medical',
      'image': 'assets/clinics/blue_horizon.jpg',
      'rating': 4.5,
      'distance': '2.5 km',
      'departments': [
        {
          'name': 'Psychology',
          'doctors': [
            {
              'name': 'Dr. Youssef Jamal',
              'image': 'assets/doctors/youssef_jamal.jpg',
              'specialty': 'Behavioral Psychologist',
              'availability': ['Mon', 'Wed', 'Fri', 'Sat'],
              'times': ['09:30 AM', '11:30 AM', '03:30 PM']
            },
          ],
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _ClinicListScreen(clinics: clinics),
    );
  }
}

class _ClinicListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> clinics;

  const _ClinicListScreen({required this.clinics});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Featured Clinics'),
        backgroundColor: Colors.white,
        foregroundColor:  const Color(0xFF0F4C4C),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemCount: clinics.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final clinic = clinics[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => _DepartmentListScreen(clinic: clinic),
                ),
              ),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16)),
                      child: Image.asset(
                        clinic['image'],
                        width: double.infinity,
                        height: 120,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 120,
                          color: Colors.grey[200],
                          child: const Icon(Icons.business, size: 60),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            clinic['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber[600], size: 16),
                              Text(
                                ' ${clinic['rating']}',
                                style: const TextStyle(fontSize: 14),
                              ),
                              const Spacer(),
                              Icon(Icons.location_on, color: Colors.grey[600], size: 16),
                              Text(
                                ' ${clinic['distance']}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DepartmentListScreen extends StatelessWidget {
  final Map<String, dynamic> clinic;

  const _DepartmentListScreen({required this.clinic});

  @override
  Widget build(BuildContext context) {
    final departments = clinic['departments'] as List<dynamic>;
    
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(clinic['name']),
        backgroundColor: const Color(0xFF0F4C4C),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Departments',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF0F4C4C),
                  ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: departments.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final dept = departments[index];
                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5F4),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          dept['name'] == 'Psychology' 
                              ? Icons.psychology 
                              : Icons.medical_services,
                          color: const Color(0xFF0F4C4C),
                        ),
                      ),
                      title: Text(
                        dept['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => _DoctorListScreen(
                            department: dept,
                            clinicName: clinic['name'],
                          ),
                        ),
                      ),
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
}

class _DoctorListScreen extends StatelessWidget {
  final Map<String, dynamic> department;
  final String clinicName;

  const _DoctorListScreen({
    required this.department,
    required this.clinicName,
  });

  @override
  Widget build(BuildContext context) {
    final doctors = department['doctors'] as List<dynamic>;
    
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(department['name']),
        backgroundColor: const Color(0xFF0F4C4C),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Specialists at $clinicName',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF0F4C4C),
                  ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: doctors.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final doctor = doctors[index];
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
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundImage: AssetImage(doctor['image']),
                                onBackgroundImageError: (_, __) => const Icon(Icons.person),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      doctor['name'],
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      doctor['specialty'],
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Icon(Icons.calendar_today, 
                                            size: 14, 
                                            color: Colors.grey[600]),
                                        const SizedBox(width: 4),
                                        Text(
                                          doctor['availability'].join(', '),
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () => _showBookingDialog(context, doctor),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF0F4C4C),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                  ),
                                  child: const Text('Book Appointment'),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => _showRegistrationDialog(context, doctor),
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(color: Color(0xFF0F4C4C)),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                  ),
                                  child: const Text(
                                    'Register as Patient',
                                    style: TextStyle(color: Color(0xFF0F4C4C)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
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

  void _showBookingDialog(BuildContext context, Map<String, dynamic> doctor) {
    String? selectedDate;
    String? selectedTime;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: Text('Book with ${doctor['name']}'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Available Days:'),
                Wrap(
                  spacing: 8,
                  children: (doctor['availability'] as List).map((day) {
                    return ChoiceChip(
                      label: Text(day),
                      selected: selectedDate == day,
                      onSelected: (selected) {
                        setState(() {
                          selectedDate = selected ? day : null;
                          selectedTime = null;
                        });
                      },
                      selectedColor: const Color(0xFFE8F5F4),
                      labelStyle: TextStyle(
                        color: selectedDate == day 
                            ? const Color(0xFF0F4C4C) 
                            : Colors.black,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                if (selectedDate != null) ...[
                  const Text('Available Times:'),
                  Wrap(
                    spacing: 8,
                    children: (doctor['times'] as List).map((time) {
                      return ChoiceChip(
                        label: Text(time),
                        selected: selectedTime == time,
                        onSelected: (selected) {
                          setState(() => selectedTime = selected ? time : null);
                        },
                        selectedColor: const Color(0xFFE8F5F4),
                        labelStyle: TextStyle(
                          color: selectedTime == time 
                              ? const Color(0xFF0F4C4C) 
                              : Colors.black,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: selectedDate != null && selectedTime != null
                    ? () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Appointment booked with ${doctor['name']} on $selectedDate at $selectedTime',
                            ),
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F4C4C),
                ),
                child: const Text('Confirm Booking'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showRegistrationDialog(BuildContext context, Map<String, dynamic> doctor) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Register with ${doctor['name']}'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Are you an existing patient of this doctor?'),
            SizedBox(height: 8),
            Text(
              'By registering, you allow this doctor to view your wellness data '
              'to better support your mental health journey.',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Registration request sent to ${doctor['name']}. '
                    'You will be notified when approved.',
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0F4C4C),
            ),
            child: const Text('Request Registration'),
          ),
        ],
      ),
    );
  }
}