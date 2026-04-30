import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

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
      appBar: AppBar(
        title: Text('My Profile'),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                age = (int.parse(age) - 1).toString();
              });
            },
            icon: Center(
              child: Icon(
                HugeIcons.strokeRoundedBubbleChatNotification,
                color: Colors.purpleAccent,
              ),
            ),
            iconSize: 26,
          ),
        ],
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // spacer
            SizedBox(height: 10),
            // avatar
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage(
                'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60',
              ),
              child: Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  // margin: EdgeInsets.only(bottom: 0.5, right: 4),
                  decoration: BoxDecoration(
                    color: Colors.purpleAccent,
                    shape: BoxShape.circle,
                  ),
                  height: 30,
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.edit, size: 18, color: Colors.white),
                    padding: const EdgeInsets.all(2),
                    constraints: const BoxConstraints(),
                  ),
                ),
              ),
            ),
            // spacer
            SizedBox(height: 10),
            // name
            Text(
              'John Doe',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            // spacer
            SizedBox(height: 2),
            // email
            Text(
              'user1@gmail.com',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}
