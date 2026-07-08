import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {

  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final bool isPassword;
  final TextInputType keyboardType;

  CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {

  bool isHidden = true;

  @override
  Widget build(BuildContext context) {

    return TextField(

      controller: widget.controller,

      keyboardType: widget.keyboardType,

      obscureText: widget.isPassword ? isHidden : false,

      decoration: InputDecoration(

        hintText: widget.hintText,

        prefixIcon: Icon(
          widget.prefixIcon,
          color: Color(0xff22C55E),
        ),

        filled: true,

        fillColor: Colors.grey.shade100,

        contentPadding: EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),

        border: OutlineInputBorder(

          borderRadius: BorderRadius.circular(15),

          borderSide: BorderSide.none,

        ),

        enabledBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(15),

          borderSide: BorderSide.none,

        ),

        focusedBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(15),

          borderSide: BorderSide(
            color: Color(0xff22C55E),
            width: 2,
          ),

        ),

        suffixIcon: widget.isPassword
            ? IconButton(

          onPressed: () {

            setState(() {

              isHidden = !isHidden;

            });

          },

          icon: Icon(

            isHidden
                ? Icons.visibility_off
                : Icons.visibility,

            color: Colors.grey,

          ),

        )
            : null,
      ),
    );
  }
}