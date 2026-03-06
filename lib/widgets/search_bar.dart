import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/listings_provider.dart';

class AppSearchBar extends ConsumerWidget {
  const AppSearchBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ctrl = TextEditingController(text: ref.read(searchQueryProvider));
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: ctrl,
        decoration: const InputDecoration(
          labelText: 'Search',
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
        ),
        onChanged: (v) {
          ref.read(searchQueryProvider.notifier).state = v;
        },
      ),
    );
  }
}
