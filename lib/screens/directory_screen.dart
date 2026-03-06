import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/listings_provider.dart';
import '../widgets/listing_tile.dart';
import '../widgets/search_bar.dart';
import '../widgets/category_filter.dart';

class DirectoryScreen extends ConsumerWidget {
  const DirectoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listings = ref.watch(filteredListingsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Directory')),
      body: Column(
        children: [
          const AppSearchBar(),
          const CategoryFilter(categories: [
            'Hospital',
            'Police Station',
            'Library',
            'Restaurant',
            'Café',
            'Park',
            'Tourist Attraction',
          ]),
          Expanded(
              child: ListView.builder(
                  itemCount: listings.length,
                  itemBuilder: (c, i) => ListingTile(listing: listings[i]))),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/create');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
