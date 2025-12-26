import 'package:flutter/material.dart';
import 'checkout_page.dart';
import 'add_delivery_address_page.dart';
import '../../models/product.dart';
import '../../widgets/custom/custom_bottom_nav.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, required this.quantity});
}

class CartPage extends StatefulWidget {
  const CartPage({Key? key}) : super(key: key);

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<CartItem> cartItems = [
    CartItem(
      product: Product(
        id: 1,
        name: 'Silver Purple Full Rim',
        price: 1100,
        imageUrl: 'assets/images/product1.png',
        userId: 1,
        isPowered: false,
      ),
      quantity: 1,
    ),
    CartItem(
      product: Product(
        id: 2,
        name: 'Silver Purple Full Rim',
        price: 1100,
        imageUrl: 'assets/images/product2.png',
        userId: 1,
        isPowered: false,
      ),
      quantity: 1,
    ),
    CartItem(
      product: Product(
        id: 3,
        name: 'Silver Purple Full Rim',
        price: 1100,
        imageUrl: 'assets/images/product3.png',
        userId: 1,
        isPowered: true,
      ),
      quantity: 1,
    ),
    CartItem(
      product: Product(
        id: 4,
        name: 'Silver Purple Full Rim',
        price: 1100,
        imageUrl: 'assets/images/product4.png',
        userId: 1,
        isPowered: false,
      ),
      quantity: 1,
    ),
    CartItem(
      product: Product(
        id: 5,
        name: 'Silver Purple Full Rim',
        price: 1100,
        imageUrl: 'assets/images/product6.png',
        userId: 1,
        isPowered: true,
      ),
      quantity: 1,
    ),
    CartItem(
      product: Product(
        id: 6,
        name: 'Silver Purple Full Rim',
        price: 149,
        imageUrl: 'assets/images/product7.png',
        userId: 1,
        isPowered: false,
      ),
      quantity: 1,
    ),
    CartItem(
      product: Product(
        id: 7,
        name: 'Silver Purple Full Rim',
        price: 150,
        imageUrl: 'assets/images/product8.png',
        userId: 1,
        isPowered: false,
      ),
      quantity: 1,
    ),
    CartItem(
      product: Product(
        id: 8,
        name: 'Silver Purple Full Rim',
        price: 1100,
        imageUrl: 'assets/images/product1.png',
        userId: 1,
        isPowered: false,
      ),
      quantity: 1,
    ),
  ];

  double get subtotal {
    return cartItems.fold(
      0.0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'My Cart',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'TomatoGrotesk',
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cartItems.length,
        itemBuilder: (context, index) {
          final item = cartItems[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Image.asset(
                item.product.imageUrl ?? 'assets/images/product1.png',
                width: 60,
                fit: BoxFit.contain,
              ),
              title: Text(item.product.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.product.category),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text(item.product.rating.toString()),
                    ],
                  ),
                ],
              ),
              trailing: Text(
                '\$${item.product.price}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: 2,
        onTap: (index) {},
      ),
    );
  }
}
