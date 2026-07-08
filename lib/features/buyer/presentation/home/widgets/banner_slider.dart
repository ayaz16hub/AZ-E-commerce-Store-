import 'package:flutter/material.dart';

import '../../../../../core/constant/app_colors.dart';


class BannerSlider extends StatelessWidget {
  const BannerSlider({super.key});

  @override
  Widget build(BuildContext context) {

    List<Color> colors = [
      AppColors.primary,
      Colors.orange,
      Colors.blue,
    ];

    return SizedBox(

      height: 170,

      child: ListView.builder(

        scrollDirection: Axis.horizontal,

        padding: EdgeInsets.symmetric(horizontal: 20),

        itemCount: colors.length,

        itemBuilder: (context, index) {

          return Container(

            width: 320,

            margin: EdgeInsets.only(right: 15),

            decoration: BoxDecoration(

              color: colors[index],

              borderRadius: BorderRadius.circular(20),

            ),

            child: Padding(

              padding: EdgeInsets.all(20),

              child: Row(

                children: [

                  Expanded(

                    child: Column(

                      crossAxisAlignment: CrossAxisAlignment.start,

                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        Text(
                          "Mega Sale",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          "Up to 50% OFF",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),

                      ],

                    ),

                  ),

                  Icon(
                    Icons.shopping_bag,
                    color: Colors.white,
                    size: 70,
                  ),

                ],

              ),

            ),

          );

        },

      ),

    );

  }

}