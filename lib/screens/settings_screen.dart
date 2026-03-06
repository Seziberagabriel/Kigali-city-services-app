import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).asData?.value;
    final notify = ref.watch(notificationToggleProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: user == null
          ? const Center(child: Text('Not logged in'))
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Email: ${user.email}'),
                  Text('UID: ${user.uid}'),
                  SwitchListTile(
                    title: const Text('Location notifications'),
                    value: notify,
                    onChanged: (v) {
                      ref.read(notificationToggleProvider.notifier).state = v;
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
