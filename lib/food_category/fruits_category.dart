import 'package:cart/product_details/detaling.dart';
import 'package:flutter/material.dart';

class FruitsCategory extends StatefulWidget {
  const FruitsCategory({super.key});

  @override
  State<FruitsCategory> createState() => _FruitsCategoryState();
}

class _FruitsCategoryState extends State<FruitsCategory> {
  final List<String> fruits = [
    'Apple',
    'Banana',
    'Orange',
    'Watermelon',
    'Strawberry',
    'Dragon Fruit',
  ];
  final List<String> images = [
    'assets/images/apple.png',
    'assets/images/banana.png',
    'assets/images/orange.png',
    'assets/images/watermelon.png',
    'assets/images/strawberry.png',
    'assets/images/dragon.png',
  ];
  final List<double> prices = [10.25, 15.55, 20.75, 25.15, 30.35, 35.55];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.count(
        crossAxisCount: 2,
        childAspectRatio: 0.9,
        children: List.generate(fruits.length, (index) {
          return Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  images[index],
                  height: MediaQuery.of(context).size.height * 0.1,
                  width: MediaQuery.of(context).size.width * 0.4,
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                Padding(
                  padding: EdgeInsets.only(left: 10, right: 10),
                  child: Text(
                    fruits[index],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 10, right: 10),
                      child: Text(
                        '''\$${prices[index]}''',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Detaling(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add_circle, color: Colors.green),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
