import 'package:flutter/material.dart';
import 'package:starter_kit/core/widgets/common/bottom_tab.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String age = '2';

  // provider() / riverpod(rtk) / setState
  // http / dio(rtk) -
  // Widget (pr)
  // BottomTabs (stl) - common widget

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile of User')),
      body: Center(
        child: Text(
          '- Age: $age',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            age = (int.parse(age) + 1).toString();
          });
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomTabs(),
    );
  }
}
