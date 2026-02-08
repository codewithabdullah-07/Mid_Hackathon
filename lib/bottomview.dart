import 'package:flutter/material.dart';
import 'package:food_couriers/cart.dart';
import 'package:food_couriers/chat.dart';
import 'package:food_couriers/home.dart';
import 'package:food_couriers/profile.dart';


class bottomview extends StatefulWidget {
  const bottomview({super.key});
  @override
  State<bottomview> createState() => _HomeViewState();
}

final List<Widget> _pages = [Home(),
                             Profilepage(),
                             CartPage(),
                             ChatPage(),
                                    ];
int _currentindex = 0;

class _HomeViewState extends State<bottomview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentindex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentindex,
        selectedItemColor: Colors.red,
        unselectedItemColor: const Color.fromRGBO(158, 158, 158, 1),
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentindex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home',backgroundColor: Colors.grey),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'profile',backgroundColor: Colors.pink),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart',backgroundColor:Colors.orange),
           BottomNavigationBarItem(icon: Icon(Icons.chat_outlined), label: 'Chat',backgroundColor:Colors.purple),
            ],
      ),
    );
  }
}