import 'package:flutter/material.dart';

class Profilepage extends StatelessWidget {
  const Profilepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0, 
        actions: const [
          Icon(Icons.notifications_none_outlined, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.payment, color: Colors.black),
          SizedBox(width: 15),
        ],
      ),
      body: Column(
        children: [
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage('assets/images/Abdullah.png'),
                ),
                const SizedBox(width: 15),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Hi, Abdullah Aftab',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'Welcome To Food Couriers',
                      style: TextStyle(color: Colors.black54, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20), 
              Expanded(
            child: ListView(
              children: [
                customListTile(Icons.assignment_ind_outlined, 'Manage Your Account'),
                const Divider(height: 1, indent: 70, color: Colors.black12),
                customListTile(Icons.history, 'Transaction History'),
                const Divider(height: 1, indent: 70, color: Colors.black12),
                customListTile(Icons.security, 'Security'),
                const Divider(height: 1, indent: 70, color: Colors.black12),
                customListTile(Icons.help_outline, 'Faq'),
                const Divider(height: 1, indent: 70, color: Colors.black12),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget customListTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF5A6B87)),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, color: Color(0xFF5A6B87)),
      ),
      trailing: const Icon(Icons.chevron_right, size: 20),
    );
  }
}