import 'package:flutter/material.dart';
import '../../../../../core/constant/app_colors.dart';

class SectionTitle extends StatelessWidget {

  final String title;
  final VoidCallback? onSeeAll;

  const SectionTitle({
    super.key,
    required this.title,
    this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(

      padding: EdgeInsets.symmetric(horizontal: 20),

      child: Row(

        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [

          Text(

            title,

            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),

          ),

          TextButton(

            onPressed: onSeeAll,

            child: Text(

              "See All",

              style: TextStyle(
                color: AppColors.primary,
              ),

            ),

          ),

        ],

      ),

    );

  }

}