import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../data/repositories/auth_repository.dart';
import '../register/register_screen.dart';
import 'widgets/login_footer.dart';
import 'widgets/login_form.dart';
import 'widgets/login_header.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../buyer/presentation/home/buyer_home_screen.dart';
import '../../../seller/seller_home_screen.dart';
import '../../data/repositories/auth_repository.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final AuthRepository authRepository = AuthRepository();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Color(0xffF8FAFC),

      body: SafeArea(

        child: SingleChildScrollView(

          child: Column(

            children: [

              LoginHeader(),

              SizedBox(height: 20),

              LoginForm(emailController: emailController, passwordController: passwordController,

                  onLogin: () async {

                    try {

                      UserCredential credential =
                      await authRepository.login(

                        email: emailController.text.trim(),
                        password: passwordController.text.trim(),

                      );

                      DocumentSnapshot userDoc =
                      await authRepository.getUser(
                        credential.user!.uid,
                      );

                      String role = userDoc["role"];

                      if (!mounted) return;

                      if (role == "buyer") {

                        Navigator.pushAndRemoveUntil(

                          context,

                          MaterialPageRoute(

                            builder: (_) => BuyerHomeScreen(),

                          ),

                              (route) => false,

                        );

                      } else {

                        Navigator.pushAndRemoveUntil(

                          context,

                          MaterialPageRoute(

                            builder: (_) => SellerDashboardScreen(),

                          ),

                              (route) => false,

                        );

                      }

                    } on FirebaseAuthException catch (e) {

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(e.message ?? "Login Failed"),
                        ),
                      );

                    } catch (e) {

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(e.toString()),
                        ),
                      );

                    }

                  },onRegister: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder: (_) => RegisterScreen(),

                      ),

                    );

                  },),

              SizedBox(height: 20),

              LoginFooter(),

              SizedBox(height: 20),

            ],
          ),
        ),
      ),
    );
  }
}