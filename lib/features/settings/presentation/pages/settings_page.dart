import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../config/theme_provider.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          _buildSection(context, 'Appearance'),
          SwitchListTile(
            title: const Text('Dark Mode'),
            subtitle: Text(isDark ? 'Dark theme enabled' : 'Light theme enabled'),
            value: isDark,
            secondary: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
            onChanged: (value) => ref.read(themeProvider.notifier).toggleTheme(),
          ),
          const Divider(),
          _buildSection(context, 'Security'),
          ListTile(
            leading: const Icon(Icons.fingerprint),
            title: const Text('Biometric Authentication'),
            subtitle: const Text('Use fingerprint or face ID'),
            trailing: Switch(value: false, onChanged: (value) {}),
          ),
          ListTile(
            leading: const Icon(Icons.lock_clock),
            title: const Text('Auto-lock'),
            subtitle: const Text('Lock app after 10 seconds'),
            trailing: Switch(value: true, onChanged: (value) {}),
          ),
          const Divider(),
          _buildSection(context, 'App Info'),
          ListTile(leading: const Icon(Icons.info_outline), title: const Text('Version'), subtitle: const Text('1.0.0')),
          ListTile(leading: const Icon(Icons.privacy_tip_outlined), title: const Text('Privacy Policy'), onTap: () {}),
          ListTile(leading: const Icon(Icons.description_outlined), title: const Text('Terms of Service'), onTap: () {}),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
    );
  }
}
