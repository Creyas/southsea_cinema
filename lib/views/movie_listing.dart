import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/models/basket_item.dart';

class MovieListing extends StatefulWidget {
  const MovieListing({
    super.key,
    required this.movie,
  });

  final Movie movie;

  @override
  State<MovieListing> createState() => _MovieListingState();
}

class _MovieListingState extends State<MovieListing> {
  int _ticketQuantity = 1;
  String _bookingMessage = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle),
      ),
      drawer: const NavDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.movie.title,
              style: const TextStyle(fontSize: 40),
            ),
            Text(
              '${widget.movie.ageRating} | ${widget.movie.runtime}',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              widget.movie.formattedPrice,
              style: const TextStyle(fontSize: 16),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                widget.movie.synopsis,
                style: const TextStyle(fontSize: 12),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                widget.movie.posterImagePath,
                width: 220,
                height: 320,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 24),
            DropdownMenu<int>(
              textStyle: const TextStyle(
                  color: cinemaBrand,
                  fontSize: 18,
                  fontWeight: FontWeight.w500),
              initialSelection: _ticketQuantity,
              onSelected: (int? value) {
                if (value != null) {
                  setState(() {
                    _ticketQuantity = value;
                  });
                }
              },
              dropdownMenuEntries: const [
                DropdownMenuEntry(value: 1, label: '1'),
                DropdownMenuEntry(value: 2, label: '2'),
                DropdownMenuEntry(value: 3, label: '3'),
                DropdownMenuEntry(value: 4, label: '4'),
                DropdownMenuEntry(value: 5, label: '5'),
              ],
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'Add to order',
              onPressed: () {
                setState(() {
                  _bookingMessage =
                      'Added $_ticketQuantity tickets to the order';
                });
                BasketRepository.instance.addItem(
                  BasketItem(
                    movie: widget.movie,
                    quantity: _ticketQuantity,
                  ),
                );
              },
            ),
            Text(_bookingMessage),
          ],
        ),
      ),
    );
  }
}
