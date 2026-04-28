import 'dart:async';
import 'package:flutter/material.dart';
import '../models/item.dart';
import '../services/firestore_service.dart';

class ItemProvider extends ChangeNotifier {
  final _firestore = FirestoreService();
  StreamSubscription? _sub;
  List<Item> items = [];
  String? error;
  ItemProvider() {
    _sub = _firestore.listenItems().listen(
      (data) {
        items = data;
        error = null;
        notifyListeners();
      },
      onError: (e) {
        error = 'Error loading items: $e';
        notifyListeners();
      },
    );
  }
  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
