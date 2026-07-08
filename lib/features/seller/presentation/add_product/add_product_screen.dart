import 'dart:io';

import 'package:flutter/material.dart';

import 'widgets/category_dropdown.dart';
import 'widgets/image_picker_widget.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/repositories/product_repository.dart';


class AddProductScreen extends StatefulWidget {

  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() =>
      _AddProductScreenState();
}

class _AddProductScreenState
    extends State<AddProductScreen> {

  File? selectedImage;

  String? selectedCategory;

  TextEditingController nameController =
  TextEditingController();

  TextEditingController descriptionController =
  TextEditingController();

  TextEditingController priceController =
  TextEditingController();

  TextEditingController stockController =
  TextEditingController();



  final ImagePicker picker = ImagePicker();

  final ProductRepository repository =
  ProductRepository();

  bool isLoading = false;



  Future<void> pickImage() async {

    XFile? image = await picker.pickImage(

      source: ImageSource.gallery,

      imageQuality: 80,

    );

    if(image==null) return;

    setState(() {

      selectedImage = File(image.path);

    });

  }


  @override
  void dispose() {

    nameController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    stockController.dispose();

    super.dispose();

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Add Product"),
      ),

      body: SingleChildScrollView(

        padding: EdgeInsets.all(20),

        child: Column(

          children: [

            ImagePickerWidget(

              image: selectedImage,

              onTap: pickImage,

            ),

            SizedBox(height: 20),

            TextField(

              controller: nameController,

              decoration: InputDecoration(

                labelText: "Product Name",

                border: OutlineInputBorder(),

              ),

            ),

            SizedBox(height: 20),

            TextField(

              controller: descriptionController,

              maxLines: 4,

              decoration: InputDecoration(

                labelText: "Description",

                border: OutlineInputBorder(),

              ),

            ),

            SizedBox(height: 20),

            CategoryDropdown(

              value: selectedCategory,

              onChanged: (value){

                setState(() {

                  selectedCategory = value;

                });

              },

            ),

            SizedBox(height: 20),

            TextField(

              controller: priceController,

              keyboardType: TextInputType.number,

              decoration: InputDecoration(

                labelText: "Price",

                border: OutlineInputBorder(),

              ),

            ),

            SizedBox(height: 20),

            TextField(

              controller: stockController,

              keyboardType: TextInputType.number,

              decoration: InputDecoration(

                labelText: "Stock",

                border: OutlineInputBorder(),

              ),

            ),

            SizedBox(height: 30),

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white
                ),

                onPressed: () async {

                  if(selectedImage==null){

                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(

                        content: Text("Please select image"),

                      ),

                    );

                    return;

                  }

                  if(selectedCategory==null){

                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(

                        content: Text("Please select category"),

                      ),

                    );

                    return;

                  }

                  if(nameController.text.isEmpty ||
                      descriptionController.text.isEmpty ||
                      priceController.text.isEmpty ||
                      stockController.text.isEmpty){

                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(

                        backgroundColor: Colors.red,
                        content: Text("Fill all fields"),

                      ),

                    );

                    return;

                  }

                  setState(() {

                    isLoading = true;

                  });

                  try {

                    await repository.addProduct(

                      image: selectedImage!,

                      productName: nameController.text.trim(),

                      description: descriptionController.text.trim(),

                      category: selectedCategory!,

                      price: double.parse(priceController.text),

                      stock: int.parse(stockController.text),

                    );

                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(
                        content: Text("Product Added Successfully 🎉"),

                        backgroundColor: Colors.green,

                      ),

                    );

                    nameController.clear();
                    descriptionController.clear();
                    priceController.clear();
                    stockController.clear();

                    setState(() {

                      selectedImage = null;
                      selectedCategory = null;

                    });

                  } catch(e){

                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(

                        content: Text(e.toString()),

                        backgroundColor: Colors.red,

                      ),

                    );

                  }


                  setState(() {

                    isLoading = false;

                  });


                },

                child: isLoading

                    ? SizedBox(

                  height:20,

                  width:20,

                  child: CircularProgressIndicator(

                    strokeWidth:2,

                    color: Colors.white,

                  ),

                )

                    : Text("Add Product"),

              ),

            )

          ],

        ),

      ),

    );

  }

}