import 'package:flutter/material.dart';

import '../../../../../core/constant/app_colors.dart';
import '../../register/register_screen.dart';


class LoginFooter extends StatelessWidget {
  const LoginFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [

        Text(
          "Don't have an account?",
          style: TextStyle(
            color: Colors.grey,
          ),
        ),

        TextButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterScreen()));
          },

          child: Text(
            "Sign Up",
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}