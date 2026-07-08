import 'package:flutter/material.dart';
import 'category_card.dart';

class CategorySection extends StatelessWidget {

  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      height: 110,

      child: ListView(

        scrollDirection: Axis.horizontal,

        padding: EdgeInsets.symmetric(horizontal: 20),

        children: [

          CategoryCard(
            icon: Icons.phone_android,
            title: "Mobiles",
          ),

          SizedBox(width: 20),

          CategoryCard(
            icon: Icons.laptop,
            title: "Laptops",
          ),

          SizedBox(width: 20),

          CategoryCard(
            icon: Icons.checkroom,
            title: "Fashion",
          ),

          SizedBox(width: 20),

          CategoryCard(
            icon: Icons.sports_esports,
            title: "Gaming",
          ),

          SizedBox(width: 20),

          CategoryCard(
            icon: Icons.watch,
            title: "Watches",
          ),

          SizedBox(width: 20),

          CategoryCard(
            icon: Icons.chair,
            title: "Furniture",
          ),

        ],

      ),

    );

  }

}