import 'package:flutter/material.dart';

import '../../model/cart_model.dart';

class CartScreen extends StatefulWidget {
  final List<CartItem> items;
  const CartScreen({super.key, required this.items});
  @override
  State<CartScreen> createState() => _CartScreenState();
}
class _CartScreenState extends State<CartScreen> {
  double get total => widget.items.fold(
        0.0,
        (sum, item) => sum + item.price * item.quantity,
      );
  // Includes every unit in each item's quantity.

  void increase(CartItem item) {
    setState(() {
      item.quantity++;
      // Rebuilds the screen so the updated quantity and total appear immediately.
    });
  }

  void decrease(CartItem item) {
    if (item.quantity <= 1) return;
    setState(() {
      item.quantity--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cart (${widget.items.length})')),
      body: ListView.builder(
        itemCount: widget.items.length, 
        // Prevents an extra row from reading past the end of the items list.
        itemBuilder: (context, i) {
          final item = widget.items[i];
          return ListTile(
              title: Text(item.name),
              subtitle: Text('${item.quantity} x \$${item.price}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: item.quantity > 1 ? () => decrease(item) : null,
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () => increase(item),
                  ),
                ],
              ),



          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: Theme.of(context).colorScheme.surface,
          child: Text(
            'Total: \$${total.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          // Shows a padded, readable total above the system navigation area with two decimals.
        ),
      ),
    );
  }
}
