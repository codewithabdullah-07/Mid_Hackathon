// import 'package:flutter/material.dart';
// import 'package:food_couriers/details.dart';
// import 'package:food_couriers/header.dart';
// import 'package:food_couriers/offerbanner.dart';

// class Home extends StatelessWidget {
//   const Home({super.key});

//   get currentPage => null;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color.fromARGB(255, 243, 230, 230),
//       body: Stack(
//         children: [

//           Column(
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: 20, top: 50),
//                     child: Center(child: Icon(Icons.menu, size: 30)),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.only(right: 10, top: 50),
//                     child: Row(
//                       children: [
//                         Icon(Icons.location_on, color: Colors.red, size: 20),
//                         Text(
//                           'DHA,Phase 2',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.only(right: 10, top: 50),
//                     child: Center(child: Icon(Icons.person, size: 30)),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 10),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: TextField(
//                   decoration: InputDecoration(
//                     hintText: 'Search for restaurants or dishes',
//                     prefixIcon: Icon(Icons.search),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                       borderSide: BorderSide.none,
//                     ),
//                     filled: true,
//                     fillColor: Colors.white,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 10),

//               GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => productdetail(
//                         context,
//                         'assets/images/banner2.0.png',
//                         'kababjees',
//                         'Doubletaker burger',
//                         'Rs 999',
//                       ),
//                     ),
//                   );
//                 },
//                 child: salebannar('', 'get now', Colors.black),
//               ),

//               SizedBox(height: 10),
//               Positioned(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: List.generate(2, (index) {
//                     return Container(
//                       margin: const EdgeInsets.all(6),
//                       width: currentPage == index ? 12 : 8,
//                       height: currentPage == index ? 12 : 8,
//                       decoration: BoxDecoration(
//                         color: currentPage == index
//                             ? Colors.white
//                             : Colors.grey,
//                         shape: BoxShape.circle,
//                       ),
//                     );
//                   }),
//                 ),
//               ),
//               SizedBox(height: 10),
//               SectionHeader('Burgers'),
//               SizedBox(height: 10),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => productdetail(
//                               context,
//                               'assets/images/burger1.png',
//                               'McDonalds',
//                               'Cheese Burger',
//                               'Rs 499',
//                             ),
//                           ),
//                         );
//                       },
//                       child: productcard(
//                         'assets/images/burger1.png',
//                         'Cheese Burger',
//                         'McDonalds',
//                         'Rs 499',
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => productdetail(
//                               context,
//                               'assets/images/burger1.png',
//                               'KFC',
//                               'Zinger Burger',
//                               'Rs 599',
//                             ),
//                           ),
//                         );
//                       },
//                       child: productcard(
//                         'assets/images/burger2.png',
//                         'Zinger Burger',
//                         'KFC',
//                         'Rs 599',
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 10),
//               SectionHeader('Pizzas'),
//               SizedBox(height: 10),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => productdetail(
//                               context,
//                               'assets/images/pizza1.png',
//                               'Dominos',
//                               'Pepperoni Pizza',
//                               'Rs 799',
//                             ),
//                           ),
//                         );
//                       },
//                       child: productcard(
//                         'assets/images/pizza1.png',
//                         'Pepperoni Pizza',
//                         'Dominos',
//                         'Rs 799',
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => productdetail(
//                               context,
//                               'assets/images/pizza2.png',
//                               'Pizza Hut',
//                               'Veggie Pizza',
//                               'Rs 699',
//                             ),
//                           ),
//                         );
//                       },
//                       child: productcard(
//                         'assets/images/pizza2.png',
//                         'Veggie Pizza',
//                         'Pizza Hut',
//                         'Rs 699',
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 10),
//               SectionHeader('Desserts'),
//               SizedBox(height: 10),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => productdetail(
//                               context,
//                               'assets/images/dessert1.png',
//                               'Baskin Robbins',
//                               'Vanilla Ice Cream',
//                               'Rs 199',
//                             ),
//                           ),
//                         );
//                       },
//                       child: productcard(
//                         'assets/images/dessert1.png',
//                         'Vanilla Ice Cream',
//                         'Baskin Robbins',
//                         'Rs 199',
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => productdetail(
//                               context,
//                               'assets/images/dessert2.png',
//                               'Walls',
//                               'Chocolate Cake',
//                               'Rs 299',
//                             ),
//                           ),
//                         );
//                       },
//                       child: productcard(
//                         'assets/images/dessert2.png',
//                         'Chocolate Cake',
//                         'Walls',
//                         'Rs 299',
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 10),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// Widget? productcard(String s, String t, String u, String v) {
//   return Container(
//     margin: EdgeInsets.all(10),
//     width: 150,
//     height: 200,
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(10),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.grey.withOpacity(0.2),
//           spreadRadius: 2,
//           blurRadius: 5,
//         ),
//       ],
//     ),
//     child: Column(
//       children: [
//         Image.asset(s, height: 100, width: 150, fit: BoxFit.cover),
//         SizedBox(height: 10),
//         Text(t, style: TextStyle(fontWeight: FontWeight.bold)),
//         Text(u, style: TextStyle(fontSize: 12, color: Colors.grey)),
//         Text(v, style: TextStyle(fontWeight: FontWeight.bold)),
//       ],
//     ),
//   );
// }
import 'package:flutter/material.dart';
import 'package:food_couriers/details.dart';
import 'package:food_couriers/header.dart';
import 'package:food_couriers/offerbanner.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 243, 230, 230),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              // ---------- TOP BAR ----------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 20, top: 20),
                    child: Icon(Icons.menu, size: 30),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Row(
                      children: const [
                        Icon(Icons.location_on, color: Colors.red, size: 20),
                        Text(
                          'DHA,Phase 2',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(right: 20, top: 20),
                    child: Icon(Icons.person, size: 30),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // ---------- SEARCH ----------
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search for restaurants or dishes',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ---------- OFFER BANNER ----------
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => productdetail(
                        context,
                        'assets/images/banner2.0.png',
                        'kababjees',
                        'Doubletaker burger',
                        'Rs 999',
                      ),
                    ),
                  );
                },
                child: salebannar('', 'get now', Colors.black),
              ),

              const SizedBox(height: 20),

              // ---------- BURGERS ----------
              SectionHeader('Burgers'),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => productdetail(
                              context,
                              'assets/images/burger1.png',
                              'McDonalds',
                              'Cheese Burger',
                              'Rs 499',
                            ),
                          ),
                        );
                      },
                      child: productcard(
                        'assets/images/burger1.png',
                        'Cheese Burger',
                        'McDonalds',
                        'Rs 499',
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => productdetail(
                              context,
                              'assets/images/burger2.png',
                              'KFC',
                              'Zinger Burger',
                              'Rs 599',
                            ),
                          ),
                        );
                      },
                      child: productcard(
                        'assets/images/burger2.png',
                        'Zinger Burger',
                        'KFC',
                        'Rs 599',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ---------- PIZZAS ----------
              SectionHeader('Pizzas'),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => productdetail(
                              context,
                              'assets/images/pizza1.png',
                              'Dominos',
                              'Pepperoni Pizza',
                              'Rs 799',
                            ),
                          ),
                        );
                      },
                      child: productcard(
                        'assets/images/pizza1.png',
                        'Pepperoni Pizza',
                        'Dominos',
                        'Rs 799',
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => productdetail(
                              context,
                              'assets/images/pizza2.png',
                              'Pizza Hut',
                              'Veggie Pizza',
                              'Rs 699',
                            ),
                          ),
                        );
                      },
                      child: productcard(
                        'assets/images/pizza2.png',
                        'Veggie Pizza',
                        'Pizza Hut',
                        'Rs 699',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ---------- DESSERTS ----------
              SectionHeader('Desserts'),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => productdetail(
                              context,
                              'assets/images/dessert1.png',
                              'Baskin Robbins',
                              'Vanilla Ice Cream',
                              'Rs 199',
                            ),
                          ),
                        );
                      },
                      child: productcard(
                        'assets/images/dessert1.png',
                        'Vanilla Ice Cream',
                        'Baskin Robbins',
                        'Rs 199',
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => productdetail(
                              context,
                              'assets/images/dessert2.png',
                              'Walls',
                              'Chocolate Cake',
                              'Rs 299',
                            ),
                          ),
                        );
                      },
                      child: productcard(
                        'assets/images/dessert2.png',
                        'Chocolate Cake',
                        'Walls',
                        'Rs 299',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

Widget productcard(String s, String t, String u, String v) {
  return Container(
    margin: const EdgeInsets.all(10),
    width: 150,
    height: 200,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          spreadRadius: 2,
          blurRadius: 5,
        ),
      ],
    ),
    child: Column(
      children: [
        Image.asset(s, height: 100, width: 150, fit: BoxFit.cover),
        const SizedBox(height: 10),
        Text(t, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(u, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(v, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    ),
  );
}
