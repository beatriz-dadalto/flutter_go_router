import 'package:flutter/material.dart';
import 'package:flutter_bottom_navigation_bar_go_router/models/user.dart';

class ProfilePage extends StatelessWidget {
  final User user;

  const ProfilePage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 80,
              child: Icon(
                Icons.person_outline,
                size: 80.0,
              ),
            ),
            SizedBox(
              height: 20.0,
            ),
            Text(
              user.name,
              style: const TextStyle(
                fontSize: 28.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 10.0,
            ),
            Text(user.email),
          ],
        ),
      ),
    );
  }
}
