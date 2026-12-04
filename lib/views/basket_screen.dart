import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';

class BasketScreen extends StatefulWidget {
  const BasketScreen({super.key});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  @override
  Widget build(BuildContext context) {
    final basket = BasketRepository.instance;
    final items = basket.getItems();

    return Scaffold(
      appBar: AppBar(title: const Text(appTitle)),
      drawer: const NavDrawer(),
      body: items.isEmpty
          ? const Center(child: Text('Your basket is empty'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (var index = 0; index < items.length; index++) ...[
                  ListTile(
                    title: Text(
                      '${items[index].quantity} × ${items[index].movie.title}',
                      style: const TextStyle(color: cinemaBrandLight),
                    ),
                    subtitle: Text(
                      '£${items[index].subtotal.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: cinemaFontMuted,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              basket.updateQuantity(
                                  index, items[index].quantity + 1);
                            });
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: items[index].quantity > 1
                              ? () {
                                  setState(() {
                                    basket.updateQuantity(
                                        index, items[index].quantity - 1);
                                  });
                                }
                              : null,
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () {
                            setState(() => basket.removeItem(index));
                          },
                        ),
                      ],
                    ),
                  ),
                  const Divider(),
                ],
                Text(
                  'Total: £${basket.total.toStringAsFixed(2)}',
                  style: const TextStyle(color: cinemaBrandLight),
                ),
                PrimaryButton(
                  label: 'Checkout',
                  onPressed: () {
                    setState(basket.clear);
                  },
                ),
              ],
            ),
    );
  }
}
