import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/listing.dart';
import '../services/listing_service.dart';

final listingServiceProvider = Provider<ListingService>((ref) => ListingService());

final allListingsProvider = StreamProvider<List<Listing>>((ref) {
  return ref.watch(listingServiceProvider).streamAll();
});

final userListingsProvider = StreamProvider.family<List<Listing>, String>((ref, uid) {
  return ref.watch(listingServiceProvider).streamByUser(uid);
});

// search and filter state
final searchQueryProvider = StateProvider<String>((ref) => '');
final categoryFilterProvider = StateProvider<String?>((ref) => null);

final filteredListingsProvider = Provider<List<Listing>>((ref) {
  final all = ref.watch(allListingsProvider).value ?? [];
  final query = ref.watch(searchQueryProvider);
  final category = ref.watch(categoryFilterProvider);
  return all.where((l) {
    final matchesName = l.name.toLowerCase().contains(query.toLowerCase());
    final matchesCat = category == null || l.category == category;
    return matchesName && matchesCat;
  }).toList();
});
