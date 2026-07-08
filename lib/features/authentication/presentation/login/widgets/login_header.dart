import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginHeader extends StatelessWidget {

  LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {

    double height = MediaQuery.of(context).size.height;

    return Column(

      children: [

        SizedBox(height: 20),

        SvgPicture.asset(

          "Assets/icons/login.svg",

          height: height * .28,

        ),

        SizedBox(height: 25),

        Text(

          "Welcome Back 👋",

          style: TextStyle(

            fontSize: 30,

            fontWeight: FontWeight.bold,

            color: Color(0xff1F2937),

          ),

        ),

        SizedBox(height: 10),

        Padding(

          padding: EdgeInsets.symmetric(horizontal: 35),

          child: Text(

            "Sign in to continue shopping and explore thousands of amazing products.",

            textAlign: TextAlign.center,

            style: TextStyle(

              fontSize: 16,

              color: Colors.grey.shade600,

              height: 1.5,

            ),

          ),

        ),

      ],

    );

  }

}