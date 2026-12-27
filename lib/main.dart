import 'package:flutter/material.dart';

import 'feature/cart/model/cart_model.dart';
import 'feature/cart/presentation/screens/cart_screen.dart';
void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: CartScreen(items: [
      CartItem('Pen', 1.5, 2),
      CartItem('Notebook', 12.99, 1),
    ]),
  ));
}