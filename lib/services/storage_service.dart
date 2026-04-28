import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final _storage = FirebaseStorage.instance;
  Future<String?> uploadImage(File image) async {
    final name = 'img_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final ref = _storage.ref().child('images/$name');
    await ref.putFile(image);
    return await ref.getDownloadURL();
  }
}
