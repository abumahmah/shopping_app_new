import 'package:flutter/material.dart';
import 'package:shopping_app_new/global_variables.dart';
import 'package:shopping_app_new/product_card.dart';
import 'package:shopping_app_new/product_details_page.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  final List<String> items = const [
    'ALL',
    'ADIDAS',
    'NIKE',
    'GUCCI',
    'VERSACE',
  ];
  late String selectedItem;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    selectedItem = items[0];
  }

  List<Map<String, dynamic>> get _visibleProducts {
    Iterable<Map<String, dynamic>> list = dynamicProducts;
    if (selectedItem != 'ALL') {
      list = list.where((p) => p['company'] == selectedItem);
    }
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      list = list.where((p) {
        final title = (p['title'] as String).toLowerCase();
        final company = (p['company'] as String).toLowerCase();
        return title.contains(q) || company.contains(q);
      });
    }
    return list.toList();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.horizontal(
        left: Radius.circular(10),
        right: Radius.circular(0),
      ),
      borderSide: BorderSide(color: Colors.black),
    );

    final visible = _visibleProducts;
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
          child: Row(
            children: [
              Icon(Icons.storefront_rounded, color: scheme.primary, size: 28),
              const SizedBox(width: 10),
              Text(
                'Sole & Style',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
              ),
            ],
          ),
        ),
        Row(
          children: [
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                'Our \nCollection',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ),
            Expanded(
              child: TextField(
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: const InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search),
                  border: border,
                  enabledBorder: border,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 80,
          child: ListView.builder(
            itemCount: items.length,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              final item = items[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedItem = item;
                    });
                  },
                  child: Chip(
                    backgroundColor: selectedItem == item
                        ? const Color.fromARGB(255, 3, 119, 7)
                        : const Color.fromARGB(255, 111, 193, 56),
                    side: const BorderSide(color: Colors.black),
                    label: Text(items[index]),
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: selectedItem == item ? Colors.white : Colors.black,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 7,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Expanded(
          child: visible.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No products match your filters',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try another brand or clear the search.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                        ),
                      ],
                    ),
                  ),
                )
              : (size.width > 650
                  ? GridView.builder(
                      itemCount: visible.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 1.2,
                      ),
                      itemBuilder: (context, index) {
                        final product = visible[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetailsPage(
                                  dynamicProducts: visible,
                                  index: index,
                                ),
                              ),
                            );
                          },
                          child: ProductCard(
                            title: product['title']?.toString() ?? '',
                            price:
                                (product['price'] as num?)?.toDouble() ?? 0.0,
                            image: product['image']?.toString() ?? '',
                            productId: product['ID'] as int,
                          ),
                        );
                      },
                    )
                  : ListView.builder(
                      itemCount: visible.length,
                      itemBuilder: (context, index) {
                        final product = visible[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetailsPage(
                                  dynamicProducts: visible,
                                  index: index,
                                ),
                              ),
                            );
                          },
                          child: ProductCard(
                            title: product['title']?.toString() ?? '',
                            price:
                                (product['price'] as num?)?.toDouble() ?? 0.0,
                            image: product['image']?.toString() ?? '',
                            productId: product['ID'] as int,
                          ),
                        );
                      },
                    )),
        ),
      ],
    );
  }
}
