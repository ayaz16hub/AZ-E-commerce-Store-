import 'package:flutter/material.dart';
import '../../../../../core/constant/app_colors.dart';


class RegisterFooter extends StatelessWidget {
  const RegisterFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(

      mainAxisAlignment: MainAxisAlignment.center,

      children: [

        Text(
          "Already have an account?",
        ),

        TextButton(

          onPressed: () {
            Navigator.pop(context);
          },

          child: Text(
            "Sign In",
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),

        )

      ],
    );
  }
}