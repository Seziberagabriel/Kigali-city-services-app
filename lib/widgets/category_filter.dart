import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/listings_provider.dart';

class CategoryFilter extends ConsumerWidget {
  final List<String> categories;
  const CategoryFilter({super.key, required this.categories});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(categoryFilterProvider);
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          ChoiceChip(
            label: const Text('All'),
            selected: selected == null,
            onSelected: (_) => ref.read(categoryFilterProvider.notifier).state = null,
          ),
          ...categories.map((cat) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  label: Text(cat),
                  selected: selected == cat,
                  onSelected: (_) => ref.read(categoryFilterProvider.notifier).state = cat,
                ),
              )),
        ],
      ),
    );
  }
}
