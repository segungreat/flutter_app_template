import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const CircleAvatar(radius: 60, child: Icon(Icons.person, size: 60)),
              const SizedBox(height: 24),
              Text('User Name', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text('user@example.com', style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 32),
              _buildProfileOption(context, Icons.edit, 'Edit Profile', () {}),
              _buildProfileOption(context, Icons.notifications_outlined, 'Notifications', () {}),
              _buildProfileOption(context, Icons.security, 'Security', () {}),
              _buildProfileOption(context, Icons.help_outline, 'Help & Support', () {}),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  // TODO: Implement logout
                  context.go(AppConstants.loginRoute);
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text('Logout'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileOption(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
