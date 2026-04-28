import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/item.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;
  Stream<List<Item>> listenItems() {
    return _db
        .collection('items')
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => Item.fromFirestore(doc.id, doc.data()))
              .toList();
        });
  }

  Future<void> addItem(String title, String? imageUrl) async {
    await _db.collection('items').add({
      'title': title,
      'imageUrl': imageUrl,
      'date': FieldValue.serverTimestamp(),
    });
  }
}
