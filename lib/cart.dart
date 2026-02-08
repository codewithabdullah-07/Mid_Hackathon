// import 'package:flutter/material.dart';
// import 'package:food_couriers/home.dart';
// import 'package:food_couriers/thankyou.dart';
// import 'package:food_couriers/bottomview.dart';

// class CartPage extends StatelessWidget {
//   const CartPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;

//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F6F6),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
//           onPressed: () {
//             Navigator.pushAndRemoveUntil(
//               context,
//               MaterialPageRoute(builder: (_) => bottomview()),
//               (route) => false,
//             );
//           },
//         ),
//         title: const Text(
//           "Order details",
//           style: TextStyle(color: Colors.black),
//         ),
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView(
//               padding: const EdgeInsets.all(16),
//               children: const [
//                 CartItem(
//                   title: "Cheese Burger",
//                   subtitle: "McDonalds",
//                   price: 499,
//                   image: "assets/images/burger1.png",
//                 ),
//                 CartItem(
//                   title: "zinger Burger",
//                   subtitle: "KFC",
//                   price: 599,
//                   image: "assets/images/burger2.png",
//                 ),
//                 CartItem(
//                   title: "Pepperoni Pizza",
//                   subtitle: "Dominos",
//                   price: 799,
//                   image: "assets/images/pizza1.png",
//                 ),
//                 CartItem(
//                   title: "Chocolate Cake",
//                   subtitle: "Walls",
//                   price: 199,
//                   image: "assets/images/dessert1.png",
//                 ),
//               ],
//             ),
//           ),

//           Container(
//             padding: const EdgeInsets.all(20),
//             decoration: const BoxDecoration(
//               color: Color(0xFFE1063A),
//               borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//             ),
//             child: Column(
//               children: [
//                 summaryRow("Sub-Total", "Rs 100"),
//                 summaryRow("Delivery Charge", "Rs 10"),
//                 summaryRow("Discount", "-Rs 10"),
//                 const Divider(color: Colors.white),
//                 summaryRow("Total", "Rs 110", isBold: true),
//                 const SizedBox(height: 15),
//                 SizedBox(
//                   width: double.infinity,
//                   height: size.width > 500 ? 60 : 50,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.white,
//                       foregroundColor: Colors.red,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                     ),
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (_) => const Thankyou()),
//                       );
//                     },
//                     child: const Text(
//                       "Place My Order",
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   static Widget summaryRow(String title, String value, {bool isBold = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//               color: Colors.white,
//               fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               color: Colors.white,
//               fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class CartItem extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final int price;
//   final String image;

//   const CartItem({
//     super.key,
//     required this.title,
//     required this.subtitle,
//     required this.price,
//     required this.image,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 14),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Row(
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: Image.asset(image, width: 70, height: 70, fit: BoxFit.cover),
//           ),
//           const SizedBox(width: 12),

//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 15,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(subtitle, style: const TextStyle(color: Colors.grey)),
//                 const SizedBox(height: 6),
//                 Text(
//                   "Rs $price",
//                   style: const TextStyle(
//                     color: Colors.red,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           Flexible(
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: const [
//                 QtyButton(icon: Icons.remove),
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 6),
//                   child: Text("1"),
//                 ),
//                 QtyButton(icon: Icons.add),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class QtyButton extends StatelessWidget {
//   final IconData icon;

//   const QtyButton({super.key, required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 24,
//       width: 24,
//       decoration: BoxDecoration(
//         color: const Color(0xFFFFE5EA),
//         borderRadius: BorderRadius.circular(6),
//       ),
//       child: Icon(icon, size: 14, color: Colors.red),
//     );
//   }
// }
import 'package:flutter/material.dart';
// import 'package:food_couriers/bottomview.dart';
import 'package:food_couriers/thankyou.dart';
// import 'package:food_couriers/homeview.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        
       
        title: const Text(
          "Order details",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                CartItem(
                  title: "Cheese Burger",
                  subtitle: "McDonalds",
                  price: 20,
                  image: "assets/images/burger1.png",
                ),
                CartItem(
                  title: "zinger Burger",
                  subtitle: "KFC",
                  price: 15,
                  image: "assets/images/burger2.png",
                ),
                CartItem(
                  title: "Pepperoni Pizza",
                  subtitle: "Dominos",
                  price: 27,
                  image: "assets/images/pizza1.png",
                ),
                CartItem(
                  title: "Chocolate Cake",
                  subtitle: "Walls",
                  price: 27,
                  image: "assets/images/dessert1.png",
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFFE1063A),
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              children: [
                summaryRow("Sub-Total", "Rs 100"),
                summaryRow("Delivery Charge", "Rs 10"),
                summaryRow("Discount", "-Rs 10"),
                const Divider(color: Colors.white),
                summaryRow("Total", "Rs 110", isBold: true),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  height: size.width > 500 ? 60 : 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const Thankyou()),
                      );
                    },
                    child: const Text(
                      "Place My Order",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget summaryRow(String title, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class CartItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final int price;
  final String image;

  const CartItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(image, width: 70, height: 70, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 6),
                Text(
                  "Rs $price",
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                QtyButton(icon: Icons.remove),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Text("1"),
                ),
                QtyButton(icon: Icons.add),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class QtyButton extends StatelessWidget {
  final IconData icon;

  const QtyButton({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      width: 24,
      decoration: BoxDecoration(
        color: const Color(0xFFFFE5EA),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, size: 14, color: Colors.red),
    );
  }
}
