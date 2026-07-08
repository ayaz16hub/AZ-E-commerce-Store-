import 'package:flutter/material.dart';

import '../../ role_selection/presentation/role_selection_screen.dart';
import '../../../../../core/constant/app_colors.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();




  bool isLoading = false;


  @override
  void dispose() {

    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }








  @override
  Widget build(BuildContext context) {

    return Container(

      margin: EdgeInsets.symmetric(horizontal: 20),

      padding: EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(25),

        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],

      ),

      child: Column(

        children: [

          CustomTextField(
            controller: nameController,
            hintText: "Full Name",
            prefixIcon: Icons.person_outline,
          ),

          SizedBox(height: 15),

          CustomTextField(
            controller: phoneController,
            hintText: "Phone Number",
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),

          SizedBox(height: 15),

          CustomTextField(
            controller: emailController,
            hintText: "Email Address",
            prefixIcon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),

          SizedBox(height: 15),

          CustomTextField(
            controller: passwordController,
            hintText: "Password",
            prefixIcon: Icons.lock_outline,
            isPassword: true,
          ),

          SizedBox(height: 15),

          CustomTextField(
            controller: confirmPasswordController,
            hintText: "Confirm Password",
            prefixIcon: Icons.lock_outline,
            isPassword: true,
          ),

          SizedBox(height: 25),

          SizedBox(
            width: double.infinity,
            height: 55,

            child: ElevatedButton(

onPressed: (){
  Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) => RoleSelectionScreen(

        name: nameController.text,

        phone: phoneController.text,

        email: emailController.text,

        password: passwordController.text,

      ),

    ),

  );
},

              style: ElevatedButton.styleFrom(

                backgroundColor: AppColors.primary,

                elevation: 0,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

              ),

              child: Text("Continue"),
              ),
            ),


        ],
      ),
    );
  }
}