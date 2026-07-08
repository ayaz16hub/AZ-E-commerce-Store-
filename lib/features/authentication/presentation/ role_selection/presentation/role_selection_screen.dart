import 'package:flutter/material.dart';
import '../../../../../core/constant/app_colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../buyer/presentation/home/buyer_home_screen.dart';
import '../../../../seller/seller_home_screen.dart';
import '../../../data/repositories/auth_repository.dart';


class RoleSelectionScreen extends StatefulWidget {
  final String name;
  final String phone;
  final String email;
  final String password;

  const RoleSelectionScreen({
    super.key,
    required this.name,
    required this.phone,
    required this.email,
    required this.password,
  });

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {

  String selectedRole = "";
  final AuthRepository authRepository = AuthRepository();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Padding(

        padding: EdgeInsets.all(20),

        child: Column(

          children: [

            SizedBox(height: 20),

            Text(
              "Who Are You?",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            SizedBox(height: 10),

            Text(
              "Select your account type",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            SizedBox(height: 40),

            roleCard(
              icon: Icons.shopping_cart_outlined,
              title: "Buyer",
              subtitle: "Buy products from sellers",
              role: "buyer",
            ),

            SizedBox(height: 20),

            roleCard(
              icon: Icons.store_outlined,
              title: "Seller",
              subtitle: "Sell your products",
              role: "seller",
            ),

            Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(

                onPressed: selectedRole.isEmpty
                    ? null
                    : () async {

                  try {

                    UserCredential credential = await authRepository.register(
                      email: widget.email,
                      password: widget.password,
                    );

                    await authRepository.saveUser(
                      uid: credential.user!.uid,
                      name: widget.name,
                      phone: widget.phone,
                      email: widget.email,
                      role: selectedRole,
                    );

                    if (!mounted) return;

                    if (selectedRole == "buyer") {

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

                  } catch (e) {

                    print(e);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(e.toString())),
                    );

                  }

                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                child: Text(
                  "Create Account",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ),
            ),

            SizedBox(height: 20),

          ],
        ),
      ),
    );
  }

  Widget roleCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String role,
  }) {

    bool isSelected = selectedRole == role;

    return InkWell(

      onTap: () {

        setState(() {

          selectedRole = role;

        });

      },

      child: AnimatedContainer(

        duration: Duration(milliseconds: 250),

        padding: EdgeInsets.all(20),

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.circular(20),

          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : Colors.grey.shade300,
            width: 2,
          ),

        ),

        child: Row(

          children: [

            CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.primary.withOpacity(.1),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: 30,
              ),
            ),

            SizedBox(width: 20),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                ],
              ),
            ),

            if (isSelected)
              Icon(
                Icons.check_circle,
                color: AppColors.primary,
              ),

          ],
        ),
      ),
    );
  }
}