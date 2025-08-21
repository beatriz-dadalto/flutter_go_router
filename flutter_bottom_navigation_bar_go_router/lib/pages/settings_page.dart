import 'package:flutter/material.dart';
import 'package:flutter_bottom_navigation_bar_go_router/models/user.dart';
import 'package:flutter_bottom_navigation_bar_go_router/router/routes.dart';
import 'package:go_router/go_router.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {

    final user = User(
      name: 'Beatriz Dadalto',
      email: 'hello@beatrizdadalto.com',
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'This is Settings Page',
              style: TextStyle(fontSize: 20.0),
            ),
            SizedBox(
              height: 20.0,
            ),
            FilledButton(
              onPressed: () => context.push(Routes.nestedProfilePage, extra: user),
              child: const Text('View Profile Page'),
            ),
          ],
        ),
      ),
    );
  }
}
