import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:record_digitization/widgets/elevated_button_widget.dart';
class ScanEntryScrren extends StatefulWidget {
  const ScanEntryScrren({super.key});

  @override
  State<ScanEntryScrren> createState() => _ScanEntryScrrenState();
}

class _ScanEntryScrrenState extends State<ScanEntryScrren> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _pagesScannedController = TextEditingController();
  final TextEditingController _pendingPagesController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  String? _selectedDepartment;
  final List<String> _departments = [
    'Distribution Development',
    'Sales',
    'Marketing',
    'Finance',
    'HR',
  ];
  String get _currentDate => DateFormat('yyyy-MM-dd').format(DateTime.now());

  void _saveData() {
    if (_formKey.currentState!.validate()) {
      final data = {
        'date': _currentDate,
        'department': _selectedDepartment,
        'pagesScanned': _pagesScannedController.text,
        'pendingPages': _pendingPagesController.text,
        'notes': _notesController.text,
      };

      debugPrint('Form Submitted: $data');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data saved successfully!')),
      );
    }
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
          'New Scan Entry',
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.blue.shade900,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Center(
                child: Text(
                  _currentDate,
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),

              // Department dropdown
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(

                  labelText: 'Department',
                  labelStyle: TextStyle(color: Colors.white,),

                  enabledBorder:
                  UnderlineInputBorder(borderSide: BorderSide(color: Colors.white),
                  ),
                ),
                dropdownColor:Colors.blue.shade900,
                value: _selectedDepartment,
                items: _departments
                    .map((dept) => DropdownMenuItem(
                  value: dept,
                  child: Text(dept, style: const TextStyle(color: Colors.white)),
                ))
                    .toList(),
                onChanged: (value) => setState(() => _selectedDepartment = value),
                validator: (value) =>
                value == null ? 'Please select a department' : null,
              ),

              const SizedBox(height: 20),

              // Pages Scanned
              TextFormField(
                controller: _pagesScannedController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Pages Scanned',
                  labelStyle: TextStyle(color: Colors.white),
                  enabledBorder:
                  UnderlineInputBorder(borderSide: BorderSide(color: Colors.white)),
                ),
                style: const TextStyle(color: Colors.white),
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter scanned pages' : null,
              ),

              const SizedBox(height: 20),

              // Pending Pages
              TextFormField(
                controller: _pendingPagesController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Pending Pages',
                  labelStyle: TextStyle(color: Colors.white),
                  enabledBorder:
                  UnderlineInputBorder(borderSide: BorderSide(color: Colors.white)),
                ),
                style: const TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 20),

              // Notes
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  labelStyle: TextStyle(color: Colors.white),
                  enabledBorder:
                  UnderlineInputBorder(borderSide: BorderSide(color: Colors.white)),
                ),
                style: const TextStyle(color: Colors.white),
                maxLines: 3,
              ),

              const SizedBox(height: 30),

              // Save button
              ElevatedButtonWidget(
                onPressed: (){},text: 'Save',
              ),
            ],
          ),
        ),
      ),
    );

  }
}
