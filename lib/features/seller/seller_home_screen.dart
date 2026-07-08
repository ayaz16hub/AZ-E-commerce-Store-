import 'package:az_store/features/seller/presentation/add_product/add_product_screen.dart';
import 'package:az_store/features/seller/presentation/orders/seller_orders_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../authentication/data/repositories/auth_repository.dart';
import '../authentication/presentation/login/login_screen.dart';
import 'presentation/my_products/my_products_screen.dart';

class SellerDashboardScreen extends StatelessWidget {
  const SellerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Color(0xffF8FAFC),
        surfaceTintColor: Colors.transparent,

        elevation: 0,

        scrolledUnderElevation: 0,

        title: Text("Seller Dashboard"),

        actions: [

          IconButton(

            onPressed: () async {

              await AuthRepository().logout();



              Navigator.pushAndRemoveUntil(

                context,

                MaterialPageRoute(

                  builder: (_) => LoginScreen(),

                ),

                    (route) => false,

              );

            },

            icon: Icon(Icons.logout),

          ),

        ],

      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(

              "Welcome Seller 👋",

              style: TextStyle(

                fontSize: 28,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 8),

            const Text(

              "Manage your products and orders",

              style: TextStyle(

                color: Colors.grey,

                fontSize: 16,

              ),

            ),

            const SizedBox(height: 30),

            GridView.count(

              shrinkWrap: true,

              physics: const NeverScrollableScrollPhysics(),

              crossAxisCount: 2,

              crossAxisSpacing: 15,

              mainAxisSpacing: 15,

              childAspectRatio: 1.1,

              children: [

                dashboardCard(

                  context,

                  icon: Icons.add_box_rounded,

                  title: "Add Product",

                  color: Colors.green,

                  onTap: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder: (_) => AddProductScreen(),

                      ),

                    );

                  },

                ),

                dashboardCard(

                  context,

                  icon: Icons.inventory,

                  title: "My Products",

                  color: Colors.blue,

                  onTap: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder: (_) => MyProductsScreen(),

                      ),

                    );

                  },

                ),

                dashboardCard(

                  context,

                  icon: Icons.shopping_bag,

                  title: "Orders",

                  color: Colors.orange,

                  onTap: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder: (_) => SellerOrdersScreen(),

                      ),

                    );

                  },

                ),

                dashboardCard(

                  context,

                  icon: Icons.person,

                  title: "Profile",

                  color: Colors.purple,

                  onTap: () {

                  },

                ),

              ],

            ),

          ],

        ),

      ),

    );
  }

  Widget dashboardCard(

      BuildContext context, {

        required IconData icon,

        required String title,

        required Color color,

        required VoidCallback onTap,

      }) {

    return InkWell(

      onTap: onTap,

      borderRadius: BorderRadius.circular(20),

      child: Container(

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.circular(20),

          boxShadow: [

            BoxShadow(

              color: Colors.black12,

              blurRadius: 8,

              offset: const Offset(0, 3),

            ),

          ],

        ),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            CircleAvatar(

              radius: 30,

              backgroundColor: color.withOpacity(.15),

              child: Icon(

                icon,

                size: 30,

                color: color,

              ),

            ),

            const SizedBox(height: 15),

            Text(

              title,

              style: const TextStyle(

                fontSize: 16,

                fontWeight: FontWeight.bold,

              ),

            ),

          ],

        ),

      ),

    );

  }

}