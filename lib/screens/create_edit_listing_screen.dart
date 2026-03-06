import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/listing.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../providers/auth_provider.dart';
import '../providers/listings_provider.dart';

class CreateEditListingScreen extends ConsumerStatefulWidget {
  final Listing? existing;
  const CreateEditListingScreen({super.key, this.existing});

  @override
  ConsumerState<CreateEditListingScreen> createState() =>
      _CreateEditListingScreenState();
}

class _CreateEditListingScreenState
    extends ConsumerState<CreateEditListingScreen> {
  final _nameCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _contactCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _latCtrl = TextEditingController();
  final _lngCtrl = TextEditingController();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.existing != null) {
      final l = widget.existing!;
      _nameCtrl.text = l.name;
      _categoryCtrl.text = l.category;
      _addressCtrl.text = l.address;
      _contactCtrl.text = l.contactNumber;
      _descCtrl.text = l.description;
      _latCtrl.text = l.latitude.toString();
      _lngCtrl.text = l.longitude.toString();
    }
  }

  void _save() async {
    setState(() => _loading = true);
    final user = ref.read(authServiceProvider).currentUser;
    if (user == null) {
      // should not happen, but stop spinner and inform user
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('You must be logged in to save.')));
      return;
    }
    final listing = Listing(
      id: widget.existing?.id ?? '',
      name: _nameCtrl.text,
      category: _categoryCtrl.text,
      address: _addressCtrl.text,
      contactNumber: _contactCtrl.text,
      description: _descCtrl.text,
      latitude: double.tryParse(_latCtrl.text) ?? 0,
      longitude: double.tryParse(_lngCtrl.text) ?? 0,
      createdBy: user.uid,
      createdAt: widget.existing?.createdAt ??
          Timestamp.now(), // import Timestamp
    );

    final service = ref.read(listingServiceProvider);
    try {
      if (widget.existing == null) {
        await service.addListing(listing);
      } else {
        await service.updateListing(listing);
      }
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.existing == null
              ? 'Create Listing'
              : 'Edit Listing')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
              TextField(controller: _categoryCtrl, decoration: const InputDecoration(labelText: 'Category')),
              TextField(controller: _addressCtrl, decoration: const InputDecoration(labelText: 'Address')),
              TextField(controller: _contactCtrl, decoration: const InputDecoration(labelText: 'Contact Number')),
              TextField(controller: _descCtrl, decoration: const InputDecoration(labelText: 'Description'), maxLines: 3),
              TextField(controller: _latCtrl, decoration: const InputDecoration(labelText: 'Latitude')),
              TextField(controller: _lngCtrl, decoration: const InputDecoration(labelText: 'Longitude')),
              const SizedBox(height: 20),
              _loading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(onPressed: _save, child: const Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
