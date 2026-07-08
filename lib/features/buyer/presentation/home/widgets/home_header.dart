import 'package:flutter/material.dart';
import '../../../../../core/constant/app_colors.dart';

class HomeHeader extends StatelessWidget {

  final String userName;

  const HomeHeader({
    super.key,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 15,
      ),

      child: Row(

        children: [

          Expanded(

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(

                  "👋 Hello,",

                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),

                ),

                SizedBox(height: 5),

                Text(

                  userName,

                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                  ),

                ),

                SizedBox(height: 5),

                Text(

                  "Let's start shopping!",

                  style: TextStyle(
                    color: Colors.grey.shade600,
                  ),

                ),

              ],

            ),

          ),

          Container(

            height: 50,
            width: 50,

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

            child: IconButton(

              onPressed: () {},

              icon: Icon(

                Icons.notifications_none_rounded,

                color: AppColors.primary,

              ),

            ),

          ),

        ],

      ),

    );

  }

}