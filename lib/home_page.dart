import 'package:flutter/material.dart';
import 'package:shopping_app_new/global_variables.dart';
import 'package:shopping_app_new/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> items = const [
    'ALL',
    'ADIDAS',
    'NIKE',
    'GUCCI',
    'VERSACE',
  ];
  late String selectedItem;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selectedItem = items[0];
  }

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.horizontal(
        left: Radius.circular(10),
        right: Radius.circular(0),
      ),
      borderSide: BorderSide(color: Colors.black),
    );
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text(
                    'Shoes \nCollection',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                ),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search',
                      prefixIcon: Icon(Icons.search),
                      border: border,
                      enabledBorder: border,
                      //focusedBorder: border,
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
                            ? Color.fromARGB(255, 3, 119, 7)
                            : const Color.fromARGB(255, 111, 193, 56),

                        side: BorderSide(color: Colors.black),
                        label: Text(items[index]),
                        labelStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: selectedItem == item
                              ? Colors.white
                              : Colors.black,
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
              //Takes the rest of the space left on the screen
              child: ListView.builder(
                itemCount: dynamicProducts.length,
                itemBuilder: (context, index) {
                  final product = dynamicProducts[index];
                  return ProductCard(
                    title: product['title'] as String,
                    price: product['price'] as double,
                    image: product['image'] as String,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//17:52
