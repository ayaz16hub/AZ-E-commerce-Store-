import 'package:flutter/material.dart';
import 'widgets/register_footer.dart';
import 'widgets/register_form.dart';
import 'widgets/register_header.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Color(0xffF8FAFC),

      body: SafeArea(

        child: SingleChildScrollView(

          child: Column(

            children: [

              RegisterHeader(),

              SizedBox(height: 20),

              RegisterForm(),

              SizedBox(height: 20),

              RegisterFooter(),

              SizedBox(height: 20),

            ],
          ),
        ),
      ),
    );
  }
}