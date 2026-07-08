import 'package:flutter/material.dart';

import '../../../authentication/data/repositories/auth_repository.dart';
import '../../../authentication/presentation/login/login_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../authentication/data/repositories/auth_repository.dart';
import '../../../authentication/presentation/login/login_screen.dart';
import '../../data/repositories/order_repository.dart';
import 'my_orders_screen.dart'; // abhi future ke liye

class BuyerProfileScreen extends StatelessWidget {

   BuyerProfileScreen({super.key});

  final AuthRepository repository = AuthRepository();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("My Profile"),

        centerTitle: true,

      ),

      body: FutureBuilder<DocumentSnapshot>(

        future: repository.getUserData(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(

              child: CircularProgressIndicator(),

            );

          }

          Map<String, dynamic> user =

          snapshot.data!.data()

          as Map<String, dynamic>;

          return Padding(

            padding: const EdgeInsets.all(20),

            child: Column(

              children: [

                const CircleAvatar(

                  backgroundColor: Colors.green,
                  radius: 45,

                  child: Icon(

                    color: Colors.white,
                    Icons.person,

                    size: 50,

                  ),

                ),

                const SizedBox(height: 20),

                Text(

                  user["name"],

                  style: const TextStyle(

                    fontSize: 24,

                    fontWeight: FontWeight.bold,

                  ),

                ),

                const SizedBox(height: 8),

                Text(user["email"]),

                const SizedBox(height: 5),

                Text(user["phone"]),

                const SizedBox(height: 40),

                Card(

                  color: Colors.white,
                  child: ListTile(

                    leading: const Icon(Icons.shopping_bag),

                    title: const Text("My Orders"),

                    trailing:

                    const Icon(Icons.arrow_forward_ios),
                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) => MyOrdersScreen(),

                        ),

                      );

                    },

                  ),

                ),

                Card(

  color: Colors.white,
  child: ListTile(

    leading: Icon(Icons.logout,color: Colors.red),

    title: Text("Logout"),

    trailing: Icon(Icons.arrow_forward_ios),

    onTap: () async {

          await AuthRepository().logout();

          Navigator.pushAndRemoveUntil(

            context,

            MaterialPageRoute(

              builder: (_) => LoginScreen(),

            ),

                (route) => false,

          );

        },



  ),

),

              ],

            ),

          );

        },

      ),

    );

  }

}






