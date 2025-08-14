import 'menu.dart';

class CartItem {
  final MenuItem item;
  int jumlah;

  CartItem({required this.item, this.jumlah = 1});
}

class Cart {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addItem(MenuItem item) {
    final index = _items.indexWhere((e) => e.item.nama == item.nama);
    if (index >= 0) {
      _items[index].jumlah++;
    } else {
      _items.add(CartItem(item: item));
    }
  }

  void removeItem(MenuItem item) {
    _items.removeWhere((e) => e.item.nama == item.nama);
  }

  void decreaseItem(MenuItem item) {
    final index = _items.indexWhere((e) => e.item.nama == item.nama);
    if (index >= 0) {
      if (_items[index].jumlah > 1) {
        _items[index].jumlah--;
      } else {
        _items.removeAt(index);
      }
    }
  }

  int get totalHarga {
    return _items.fold(
        0, (sum, element) => sum + (element.item.harga * element.jumlah));
  }
}
