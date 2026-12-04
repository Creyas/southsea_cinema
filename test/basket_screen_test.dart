import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/views/basket_screen.dart';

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
  setUp(() {
    BasketRepository.instance.clear();
  });

  testWidgets('shows an empty message when the basket is empty', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: BasketScreen()));

    expect(find.text('Your basket is empty'), findsOneWidget);
  });

  testWidgets('shows ticket details and updates quantity and total', (
    tester,
  ) async {
    BasketRepository.instance.addItem(
      const BasketItem(movie: testMovie, quantity: 2),
    );

    await tester.pumpWidget(const MaterialApp(home: BasketScreen()));

    expect(find.text('2 × Test Movie'), findsOneWidget);
    expect(find.text('£17.00'), findsOneWidget);
    expect(find.text('Total: £17.00'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('3 × Test Movie'), findsOneWidget);
    expect(find.text('£25.50'), findsOneWidget);
    expect(find.text('Total: £25.50'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    expect(find.text('2 × Test Movie'), findsOneWidget);
  });

  testWidgets('delete and checkout empty the basket', (tester) async {
    BasketRepository.instance.addItem(
      const BasketItem(movie: testMovie, quantity: 1),
    );

    await tester.pumpWidget(const MaterialApp(home: BasketScreen()));

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pump();

    expect(find.text('Your basket is empty'), findsOneWidget);
  });

  testWidgets('removes an item and checkout clears the remaining basket',
      (tester) async {
    final basket = BasketRepository.instance;
    basket.addItem(const BasketItem(movie: testMovie, quantity: 1));
    basket.addItem(const BasketItem(movie: testMovie, quantity: 2));

    await tester.pumpWidget(const MaterialApp(home: BasketScreen()));

    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pump();

    expect(find.text('2 × Test Movie'), findsOneWidget);

    await tester.tap(find.text('Checkout'));
    await tester.pump();

    expect(basket.getItems(), isEmpty);
    expect(find.text('Your basket is empty'), findsOneWidget);
  });
}