import 'package:flutter/material.dart';
import 'package:record_digitization/view/screens/dashboard.dart';
import 'package:record_digitization/view/screens/scan_entry.dart';
import 'package:record_digitization/widgets/elevated_button_widget.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900,
      appBar: AppBar(
        shadowColor: Colors.white12,
        elevation: 2,
        centerTitle: true,
        title: const Text(
          'Home',
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.blue.shade900,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'Assets/images/mlogo.png',
                    scale: 7,
                  ),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              const Center(
                child: Text(
                  'Rocords Digitization',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButtonWidget(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const ScanEntryScrren()));
                      },
                      text: 'Add New Entry',
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButtonWidget(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const DashBoardScreen()));
                      },
                      text: 'Dashboard',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
