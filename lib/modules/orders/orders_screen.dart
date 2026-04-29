import 'package:flutter/material.dart';
import 'package:starter_kit/core/widgets/common/bottom_tab.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders Screen')),
      body: const Center(
        child: Text(
          'This is the Orders Screen',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: BottomTabs(),
    );
  }
}
