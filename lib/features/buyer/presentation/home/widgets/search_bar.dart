import 'package:flutter/material.dart';
import '../../../../../core/constant/app_colors.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),

      child: Row(

        children: [

          Expanded(

            child: Container(

              height: 55,

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius: BorderRadius.circular(15),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],

              ),

              child: TextField(

                decoration: InputDecoration(

                  hintText: "Search products",

                  prefixIcon: Icon(
                    Icons.search,
                    color: AppColors.primary,
                  ),

                  border: InputBorder.none,

                  contentPadding: EdgeInsets.symmetric(vertical: 16),

                ),

              ),

            ),

          ),

          SizedBox(width: 15),

          Container(

            height: 55,
            width: 55,

            decoration: BoxDecoration(

              color: AppColors.primary,

              borderRadius: BorderRadius.circular(15),

            ),

            child: IconButton(

              onPressed: () {},

              icon: Icon(
                Icons.tune,
                color: Colors.white,
              ),

            ),

          ),

        ],

      ),

    );
  }
}