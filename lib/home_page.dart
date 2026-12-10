import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app_new/cart_provider.dart';
import 'package:shopping_app_new/product_list.dart';
import 'cart_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentPage = 0;

  late final List<Widget> _pages = [
    const ProductList(),
    Cartpage(onBackToShop: _goToShop),
  ];

  void _goToShop() {
    setState(() => currentPage = 0);
  }

  @override
  Widget build(BuildContext context) {
    final cartCount = context.watch<CartProvider>().cart.length;

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: currentPage, children: _pages),
      ),
      bottomNavigationBar: BottomNavigationBar(
        iconSize: 30,
        currentIndex: currentPage,
        onTap: (index) {
          setState(() {
            currentPage = index;
          });
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home, opticalSize: 2.0),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_cart, opticalSize: 2.0),
            ),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}
