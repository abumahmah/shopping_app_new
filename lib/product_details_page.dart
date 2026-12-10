import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app_new/cart_provider.dart';

class ProductDetailsPage extends StatefulWidget {
  final List<Map<String, dynamic>> dynamicProducts;
  final int index;
  const ProductDetailsPage({
    super.key,
    required this.dynamicProducts,
    required this.index,
  });

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int selectedSize = 0;

  Map<String, dynamic> get _product => widget.dynamicProducts[widget.index];

  String get _heroTag => 'product-img-${_product['ID']}';

  void _addToCart(BuildContext context) {
    if (selectedSize == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a size!'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    final entry = <String, dynamic>{
      'ID': _product['ID'],
      'title': _product['title'],
      'price': _product['price'],
      'image': _product['image'],
      'company': _product['company'],
      'sizes': selectedSize,
    };
    final sizeLabel = _product['sizeLabel'];
    if (sizeLabel != null) entry['sizeLabel'] = sizeLabel;
    context.read<CartProvider>().addProduct(entry);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Product added successfully!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    final sizes = _product['sizes'] as List<dynamic>;
    if (sizes.isNotEmpty) {
      selectedSize = sizes.first as int;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Product Details',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: MediaQuery.of(context).orientation == Orientation.portrait
            ? Column(
                children: [
                  Text(
                    _product['title'] as String,
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      _product['description'] as String,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  const Spacer(),
                  Expanded(
                    flex: 10,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Hero(
                        tag: _heroTag,
                        child: Material(
                          color: Colors.transparent,
                          child: Image.asset(
                            _product['image'] as String,
                            fit: BoxFit.contain,
                            width: double.infinity,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(flex: 2),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 250,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 198, 209, 191),
                        borderRadius: BorderRadius.circular(35),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20),
                          Text(
                            '\$${_product['price']}',
                            style: Theme.of(context).textTheme.titleLarge,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 65,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount:
                                  (_product['sizes'] as List<int>).length,
                              itemBuilder: (context, sizeIndex) {
                                final size =
                                    (_product['sizes'] as List<int>)[sizeIndex];
                                return Padding(
                                  padding: const EdgeInsets.all(13.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedSize = size;
                                      });
                                    },
                                    child: Chip(
                                      label: Text(
                                        size.toString(),
                                        style: TextStyle(
                                          color: selectedSize == size
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                      ),
                                      backgroundColor: selectedSize == size
                                          ? Theme.of(
                                              context,
                                            ).colorScheme.primary
                                          : null,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 30),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                            ),
                            child: ElevatedButton(
                              onPressed: () => _addToCart(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(double.infinity, 50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Add to Cart',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            : SingleChildScrollView(
                child: Column(
                  children: [
                    Text(
                      _product['title'] as String,
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        _product['description'] as String,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Hero(
                        tag: _heroTag,
                        child: Material(
                          color: Colors.transparent,
                          child: Image.asset(
                            _product['image'] as String,
                            fit: BoxFit.contain,
                            width: double.infinity,
                            height: 300,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 250,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 198, 209, 191),
                          borderRadius: BorderRadius.circular(35),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 20),
                            Text(
                              '\$${_product['price']}',
                              style: Theme.of(context).textTheme.titleLarge,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              height: 65,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount:
                                    (_product['sizes'] as List<int>).length,
                                itemBuilder: (context, sizeIndex) {
                                  final size =
                                      (_product['sizes'] as List<int>)[sizeIndex];
                                  return Padding(
                                    padding: const EdgeInsets.all(13.0),
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          selectedSize = size;
                                        });
                                      },
                                      child: Chip(
                                        label: Text(
                                          size.toString(),
                                          style: TextStyle(
                                            color: selectedSize == size
                                                ? Colors.white
                                                : Colors.black,
                                          ),
                                        ),
                                        backgroundColor: selectedSize == size
                                            ? Theme.of(
                                                context,
                                              ).colorScheme.primary
                                            : null,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 30),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                              ),
                              child: ElevatedButton(
                                onPressed: () => _addToCart(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  foregroundColor: Colors.white,
                                  minimumSize: const Size(double.infinity, 50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  'Add to Cart',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
