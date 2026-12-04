import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';

const testMovie = Movie(
  id: 'test-movie',
  title: 'Test Movie',
  synopsis: 'Test synopsis',
  ageRating: 'PG',
  runtime: '1h 30m',
  screeningTime: '18:00',
  ticketPrice: 8.50,
  posterImagePath: 'assets/images/test.jpg',
);

void main() {
  final basket = BasketRepository.instance;

  setUp(() {
    basket.clear();
  });

  test('starts empty with a zero total', () {
    expect(basket.getItems(), isEmpty);
    expect(basket.total, 0.0);
  });

  test('adds an item and calculates its total', () {
    basket.addItem(const BasketItem(movie: testMovie, quantity: 2));

    expect(basket.getItems(), hasLength(1));
    expect(basket.getItems().first.subtotal, 17.0);
    expect(basket.total, 17.0);
  });

  test('updates an item quantity and recalculates the total', () {
    basket.addItem(const BasketItem(movie: testMovie, quantity: 2));

    basket.updateQuantity(0, 3);

    expect(basket.getItems().first.quantity, 3);
    expect(basket.total, 25.5);
  });

  test('removes items and clears the basket', () {
    basket.addItem(const BasketItem(movie: testMovie, quantity: 1));
    basket.addItem(const BasketItem(movie: testMovie, quantity: 2));

    basket.removeItem(0);

    expect(basket.getItems(), hasLength(1));
    expect(basket.total, 17.0);

    basket.clear();

    expect(basket.getItems(), isEmpty);
    expect(basket.total, 0.0);
  });
}