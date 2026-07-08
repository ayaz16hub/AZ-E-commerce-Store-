import 'package:az_store/features/buyer/presentation/home/widgets/banner_slider.dart';
import 'package:az_store/features/buyer/presentation/home/widgets/category_section.dart';
import 'package:az_store/features/buyer/presentation/home/widgets/product_grid.dart';
import 'package:az_store/features/buyer/presentation/home/widgets/search_bar.dart';
import 'package:flutter/material.dart';

import '../../../authentication/data/repositories/auth_repository.dart';
import '../../../authentication/presentation/login/login_screen.dart';
import '../profile/buyer_profile_screen.dart';
import 'widgets/home_header.dart';
import 'widgets/section_title.dart';
import '../cart/cart_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../authentication/data/repositories/auth_repository.dart';

class BuyerHomeScreen extends StatefulWidget {

  const BuyerHomeScreen({super.key});

  @override
  State<BuyerHomeScreen> createState() => _BuyerHomeScreenState();
}

class _BuyerHomeScreenState extends State<BuyerHomeScreen> {

  String userName = "";

  final AuthRepository repository =
  AuthRepository();

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {

    DocumentSnapshot user =
    await repository.getUserData();

    setState(() {

      userName = user["name"];

    });

  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(

        backgroundColor: Color(0xffF8FAFC),
        surfaceTintColor: Colors.transparent,

        elevation: 0,

        scrolledUnderElevation: 0,

        title: Center(child: Text("Buyer Home")),

        actions: [

          IconButton(

            onPressed: () {

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) => CartScreen(),

                ),

              );

            },

            icon: const Icon(Icons.shopping_cart_outlined),

          ),


          IconButton(

            icon: Icon(Icons.person_outline),

            onPressed: () {

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) => BuyerProfileScreen(),

                ),

              );

            },

          ),


        ],

      ),
      backgroundColor: Color(0xffF8FAFC),

      body: SafeArea(

        child: SingleChildScrollView(

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              HomeHeader(

                userName:
                userName.isEmpty
                    ? "Loading..."
                    : userName,

              ),

              SizedBox(height: 20),

              SearchBarWidget(),

              SizedBox(height: 30),

              SectionTitle(
                title: "Special Offers",
              ),

              SizedBox(height: 20),

              BannerSlider(),

              SizedBox(height: 30),

              SectionTitle(
                title: "Categories",
              ),

              SizedBox(height: 20),

              CategorySection(),

              SizedBox(height: 30),

              SectionTitle(
                title: "Popular Products",
              ),

              SizedBox(height: 20),

              ProductGrid(),

              SizedBox(height: 30),

            ],

          ),

        ),

      ),

    );

  }
}