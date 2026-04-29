import 'package:flutter/material.dart';
import 'package:starter_kit/core/widgets/common/bottom_tab.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Appointment Screen')),
      body: const Center(
        child: Text(
          'This is the Appointment Screen',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: BottomTabs(),
    );
  }
}
