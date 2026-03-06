import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/listing.dart';

class ListingService {
  final CollectionReference _col =
      FirebaseFirestore.instance.collection('listings');

  Stream<List<Listing>> streamAll() {
    return _col.snapshots().map((snap) =>
        snap.docs.map((doc) => Listing.fromDocument(doc)).toList());
  }

  Stream<List<Listing>> streamByUser(String uid) {
    return _col
        .where('createdBy', isEqualTo: uid)
        .snapshots()
        .map((snap) => snap.docs.map((doc) => Listing.fromDocument(doc)).toList());
  }

  Future<void> addListing(Listing listing) {
    return _col.add(listing.toMap());
  }

  Future<void> updateListing(Listing listing) {
    return _col.doc(listing.id).update(listing.toMap());
  }

  Future<void> deleteListing(String id) {
    return _col.doc(id).delete();
  }
}
