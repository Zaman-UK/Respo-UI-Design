import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  // Dummy date
  DateTime selectedDate = DateTime(2025, 11, 5);

  // Dummy department data
  final List<Map<String, dynamic>> departments = [
    {'name': 'Distribution Development', 'pages': 11730},
    {'name': 'Mis', 'pages': 4590},
    {'name': 'Compression(T)', 'pages': 3113},
    {'name': 'Store Section', 'pages': 685},
    {'name': 'Managing Director Office', 'pages': 537},
    {'name': 'Accounts', 'pages': 239},
    {'name': 'Administration', 'pages': 2},
  ];

  void _previousDate() {
    setState(() {
      selectedDate = selectedDate.subtract(const Duration(days: 1));
    });
  }

  void _nextDate() {
    setState(() {
      selectedDate = selectedDate.add(const Duration(days: 1));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900,
      appBar: AppBar(
        shadowColor: Colors.white12,
        elevation: 2,
        centerTitle: true,
        title: const Text(
          'Dashboard',
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.blue.shade900,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            // Date Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: _previousDate,
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                ),
                Text(
                  '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}',
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
                IconButton(
                  onPressed: _nextDate,
                  icon:
                      const Icon(Icons.arrow_forward_ios, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Summary Cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _summaryCard('Total Pages\nScanned', '20896', Colors.green.shade400),
                _summaryCard(
                    'Pending Pages\nfor Archiving', '8410', Colors.red.shade400),
                _summaryCard('Total Departs\n Scan', '7', Colors.indigo.shade400),
              ],
            ),
            const SizedBox(height: 10),

            const Padding(
              padding: EdgeInsets.only(left: 5),
              child: Text(
                'Top 5 Departments',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Department List
            Column(
              children: departments.asMap().entries.map((entry) {
                final index = entry.key;
                final dept = entry.value;
                final maxPages = departments.first['pages'] as int;

                return Card(

                  color: Colors.indigo,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),

                  ),

                  margin: const EdgeInsets.symmetric(vertical: 5),


                  child: ListTile(
                    title: Text(
                      '${index + 1}. ${dept['name']}',
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        LinearProgressIndicator(
                          value: (dept['pages'] as int) / maxPages,
                          color: Colors.cyanAccent,
                          backgroundColor: Colors.white,

                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${dept['pages']}',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // Widget for summary cards
  Widget _summaryCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.9),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
