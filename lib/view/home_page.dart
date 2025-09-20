import 'package:cart/model/controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Controller>(
      builder: (context, controller, child) {
        return Scaffold(
          bottomNavigationBar: BottomNavigationBar(
            selectedItemColor: Colors.green[400],
            unselectedItemColor: Colors.grey[600],
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
            currentIndex: controller.selectedIndex,
            onTap: (value) {
              controller.updateIndex(value);
            },
            items: [
              BottomNavigationBarItem(
                icon: IconButton(
                  icon: Icon(
                    controller.selectedIndex == 0
                        ? Icons.home
                        : Icons.home_outlined,
                  ),
                  onPressed: () {
                    controller.updateIndex(0);
                  },
                ),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: IconButton(
                  icon: Icon(
                    controller.selectedIndex == 1
                        ? Icons.shopping_cart
                        : Icons.shopping_cart_outlined,
                  ),
                  onPressed: () {
                    controller.updateIndex(1);
                  },
                ),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: IconButton(
                  icon: Icon(
                    controller.selectedIndex == 2
                        ? Icons.person
                        : Icons.person_outline,
                  ),
                  onPressed: () {
                    controller.updateIndex(2);
                  },
                ),
                label: 'Profile',
              ),
            ],
          ),
          body: controller.screen[controller.selectedIndex],
        );
      },
    );
  }
}
