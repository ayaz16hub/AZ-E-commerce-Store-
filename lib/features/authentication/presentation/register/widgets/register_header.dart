import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';import '../../../../../core/constant/app_colors.dart';



class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key});

  @override
  Widget build(BuildContext context) {

    double height = MediaQuery.of(context).size.height;

    return Column(
      children: [

        SizedBox(height: 20),

        SvgPicture.asset(
          "Assets/icons/register.svg",
          height: height * .25,
        ),

        SizedBox(height: 20),

        Text(
          "Create Account 🚀",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
        ),

        SizedBox(height: 10),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 35),
          child: Text(
            "Create your account and start shopping with thousands of products.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ),

      ],
    );
  }
}