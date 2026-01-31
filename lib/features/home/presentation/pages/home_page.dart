import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home, size: 100),
            const SizedBox(height: 24),
            Text('Home Page', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Example: Navigate to another screen (full screen)
                // This will dismiss bottom navigation
                // context.go('/some-full-screen-page');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Navigate to full screen page')),
                );
              },
              child: const Text('Go to Detail Page'),
            ),
          ],
        ),
      ),
    );
  }
}
