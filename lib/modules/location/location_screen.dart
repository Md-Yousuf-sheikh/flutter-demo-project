import 'package:flutter/material.dart';
import 'package:starter_kit/core/widgets/common/bottom_tab.dart';

class LocationScreen extends StatelessWidget {
  const LocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Location Screen')),
      body: const Center(
        child: Text(
          'This is the Location Screen',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: BottomTabs(),
    );
  }
}
