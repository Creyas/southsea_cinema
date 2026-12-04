import 'package:southsea_cinema/models/movie.dart';

class BasketItem {
  const BasketItem({
    required this.movie,
    required this.quantity,
  });

  final Movie movie;
  final int quantity;

  double get subtotal => movie.ticketPrice * quantity;
}