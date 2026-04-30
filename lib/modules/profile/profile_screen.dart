import 'package:flutter/material.dart';
import 'dart:io';

import 'package:hugeicons/hugeicons.dart';
import 'package:image_picker/image_picker.dart';
import 'package:starter_kit/modules/profile/widgets/profile_list_card.dart';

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

  final List<Map<String, dynamic>> accountItems = [
    {
      'title': 'Address',
      'icon': HugeIcons.strokeRoundedLocation01,
      'onTap': () {},
    },
    {
      'title': 'Payment Info',
      'icon': HugeIcons.strokeRoundedCreditCard,
      'onTap': () {},
    },
  ];

  final ImagePicker _picker = ImagePicker();
  XFile? _profileImage;

  final List<Map<String, dynamic>> appItems = [
    {
      'title': 'Notifications',
      'icon': HugeIcons.strokeRoundedNotification01,
      'onTap': () {},
    },
    {
      'title': 'Help & Support',
      'icon': HugeIcons.strokeRoundedHelpCircle,
      'onTap': () {},
    },
    {
      'title': 'Terms & Conditions',
      'icon': HugeIcons.strokeRoundedLegalDocument01,
      'onTap': () {},
    },
    {
      'title': 'Privacy Policy',
      'icon': HugeIcons.strokeRoundedShield01,
      'onTap': () {},
    },
    {
      'title': 'Logout',
      'icon': HugeIcons.strokeRoundedLogout01,
      'onTap': () {},
    },
  ];

  Future<void> _pickProfileImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 600,
    );

    if (image != null) {
      setState(() {
        _profileImage = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // spacer
            const SizedBox(height: 10),
            // avatar
            CircleAvatar(
              radius: 40,
              backgroundImage: _profileImage != null
                  ? FileImage(File(_profileImage!.path)) as ImageProvider
                  : const NetworkImage(
                      'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60',
                    ),
              child: Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 2, right: 2),
                  decoration: BoxDecoration(
                    color: Colors.purpleAccent,
                    shape: BoxShape.circle,
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  height: 30,
                  width: 30,
                  child: IconButton(
                    onPressed: _pickProfileImage,
                    icon: const Icon(Icons.edit, size: 18, color: Colors.white),
                    padding: const EdgeInsets.all(2),
                    constraints: const BoxConstraints(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'John Doe',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(
              'user1@gmail.com',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 10),
            // Wallet / points
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Text(
                              'Wallet',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                            Text(
                              '\$100',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Center(
                          child: Icon(
                            HugeIcons.strokeRoundedWallet01,
                            size: 32,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Text(
                              'Points',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                            Text(
                              '250',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Center(
                          child: Icon(
                            HugeIcons.strokeRoundedBitcoinBag,
                            size: 32,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Container(
              alignment: Alignment.centerLeft,
              color: Colors.purple.shade100,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: const Text(
                'My Account',
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            ),
            const SizedBox(height: 15),
            ...accountItems.map(
              (item) => ProfileListCard(
                title: item['title'] as String,
                icon: item['icon'] as IconData,
                onTap: item['onTap'] as VoidCallback,
              ),
            ),
            const SizedBox(height: 15),
            Container(
              alignment: Alignment.centerLeft,
              color: Colors.purple.shade100,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: const Text(
                'About the App',
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            ),
            const SizedBox(height: 15),
            ...appItems.map(
              (item) => ProfileListCard(
                title: item['title'] as String,
                icon: item['icon'] as IconData,
                onTap: item['onTap'] as VoidCallback,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
