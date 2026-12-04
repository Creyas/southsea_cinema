import 'package:southsea_cinema/models/basket_item.dart';

class BasketRepository {
  BasketRepository._internal();

  static final BasketRepository instance = BasketRepository._internal();

  final List<BasketItem> _items = [];

  List<BasketItem> getItems() => List.unmodifiable(_items);

  void addItem(BasketItem item) {
    _items.add(item);
  }

  void removeItem(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
    }
  }

  double get total => _items.fold(0.0, (sum, item) => sum + item.subtotal);

  void clear() {
    _items.clear();
  }

  void updateQuantity(int index, int quantity) {
    if (index < 0 || index >= _items.length || quantity < 1) return;

    final item = _items[index];
    _items[index] = BasketItem(
      movie: item.movie,
      quantity: quantity,
    );
  }
}
