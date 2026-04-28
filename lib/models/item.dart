class Item {
  final String id;
  final String title;
  final String? imageUrl;
  Item({required this.id, required this.title, this.imageUrl});
  factory Item.fromFirestore(String id, Map<String, dynamic> data) {
    return Item(id: id, title: data['title'] ?? '', imageUrl: data['imageUrl']);
  }
}
