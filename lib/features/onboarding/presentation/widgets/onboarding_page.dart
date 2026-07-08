import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingPage extends StatelessWidget {

  final String image;
  final String title;
  final String description;

const  OnboardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return SafeArea(
      child: SingleChildScrollView(

        physics: NeverScrollableScrollPhysics(),

        child: Padding(

          padding: EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 20,
          ),

          child: Column(

            children: [

              SizedBox(height: height * 0.05),

              /// SVG IMAGE

              SvgPicture.asset(
                image,
                height: height * 0.38,
              ),

              SizedBox(height: 40),

              /// TITLE

              Text(

                title,

                textAlign: TextAlign.center,

                style: TextStyle(

                  fontSize: 30,

                  fontWeight: FontWeight.bold,

                  color: Color(0xff1F2937),

                ),
              ),

              SizedBox(height: 20),

              /// DESCRIPTION

              SizedBox(

                width: width * .85,

                child: Text(

                  description,

                  textAlign: TextAlign.center,

                  style: TextStyle(

                    fontSize: 17,

                    height: 1.6,

                    color: Colors.grey.shade600,

                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}