import 'package:flutter/material.dart';
import '../models/listing.dart';

class ListingTile extends StatelessWidget {
  final Listing listing;
  final VoidCallback? onTap;

  const ListingTile({super.key, required this.listing, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(listing.name),
      subtitle: Text('${listing.category} • ${listing.address}'),
      trailing: Text('${listing.latitude.toStringAsFixed(2)},${listing.longitude.toStringAsFixed(2)}'),
      onTap: onTap ?? () {
        Navigator.pushNamed(
          context,
          '/detail',
          arguments: listing,
        );
      },
    );
  }
}
