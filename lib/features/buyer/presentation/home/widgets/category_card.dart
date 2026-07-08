import 'package:flutter/material.dart';
import '../../../../../core/constant/app_colors.dart';

class CategoryCard extends StatelessWidget {

  final IconData icon;
  final String title;

  const CategoryCard({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Column(

      children: [

        Container(

          height: 70,
          width: 70,

          decoration: BoxDecoration(

            color: AppColors.primary.withOpacity(.1),

            borderRadius: BorderRadius.circular(20),

          ),

          child: Icon(
            icon,
            color: AppColors.primary,
            size: 35,
          ),

        ),

        SizedBox(height: 10),

        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),

      ],

    );

  }

}