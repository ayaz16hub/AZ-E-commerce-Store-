import 'package:flutter/material.dart';

class CategoryDropdown extends StatelessWidget {

  final String? value;
  final ValueChanged<String?> onChanged;

  CategoryDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final List<String> categories = [

    "Mobiles",
    "Laptops",
    "Fashion",
    "Gaming",
    "Furniture",
    "Beauty",
    "Sports",

  ];

  @override
  Widget build(BuildContext context) {

    return DropdownButtonFormField<String>(

      value: value,

      decoration: InputDecoration(

        labelText: "Category",

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),

      ),

      items: categories.map((category) {

        return DropdownMenuItem(

          value: category,

          child: Text(category),

        );

      }).toList(),

      onChanged: onChanged,

    );

  }

}