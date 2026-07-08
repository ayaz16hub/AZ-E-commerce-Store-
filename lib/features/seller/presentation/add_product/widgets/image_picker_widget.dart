import 'dart:io';

import 'package:flutter/material.dart';

class ImagePickerWidget extends StatelessWidget {

  final File? image;
  final VoidCallback onTap;

  const ImagePickerWidget({
    super.key,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        height: 180,
        width: double.infinity,

        decoration: BoxDecoration(

          color: Colors.grey.shade100,

          borderRadius: BorderRadius.circular(20),

          border: Border.all(
            color: Colors.grey.shade300,
          ),

        ),

        child: image == null

            ? Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(
              Icons.cloud_upload_outlined,
              size: 55,
              color: Colors.grey,
            ),

            SizedBox(height: 15),

            Text(
              "Tap to select product image",
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),

          ],

        )

            : ClipRRect(

          borderRadius: BorderRadius.circular(20),

          child: Image.file(
            image!,
            fit: BoxFit.cover,
          ),

        ),

      ),

    );

  }

}