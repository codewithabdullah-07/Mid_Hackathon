import 'package:flutter/material.dart';

Widget bannar(String title,String subtitle,dynamic color,String image){ 
  return Container(
          width: 300,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(25),
            image: DecorationImage(image: AssetImage(image))
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Special Offer',
                style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Text(
                subtitle,
                style: const TextStyle(fontWeight: FontWeight.w500,color: Colors.white),
                
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  "Order Now",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
);}
Widget salebannar(String title, String subtitle, Color color)
 {
  return SizedBox(
    height: 192,
    child: Center(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            bannar("Feburary Special", "we are here with the best deserts in town.", Colors.white,'assets/images/banner1.png'),
            


      ],
    ),
  ),),);
}