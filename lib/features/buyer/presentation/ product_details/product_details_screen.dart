import 'package:flutter/material.dart';

import '../../../../core/model/product_model.dart';
import '../../data/repositories/cart_repository.dart';




class ProductDetailsScreen extends StatefulWidget {

  final ProductModel product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState
    extends State<ProductDetailsScreen> {

  final CartRepository repository =
  CartRepository();

  bool isLoading = false;

  int quantity = 1;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor: Color(0xffF8FAFC),
        surfaceTintColor: Colors.transparent,

        elevation: 0,

        scrolledUnderElevation: 0,
        title: Center(child: Text("Product Details")),
      ),

      bottomNavigationBar: Padding(

        padding: EdgeInsets.all(20),

        child: SizedBox(

          height: 55,

          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white
            ),

            onPressed: isLoading
                ? null
                : () async {

              setState(() {

                isLoading = true;

              });

              await repository.addToCart(
                widget.product,
              );

              setState(() {

                isLoading = false;

              });

              ScaffoldMessenger.of(context)
                  .showSnackBar(

                SnackBar(

                  content: Text(
                    "Added To Cart",
                  ),

                ),

              );

            },

            child: isLoading

                ? SizedBox(

              height: 20,
              width: 20,

              child:
              CircularProgressIndicator(

                strokeWidth: 2,
                color: Colors.white,

              ),

            )

                : Text("Add To Cart"),

          ),

        ),

      ),

      body: SingleChildScrollView(

        padding: EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            ClipRRect(

              borderRadius:
              BorderRadius.circular(20),

              child: Image.network(

                widget.product.imageUrl,

                height: 300,

                width: double.infinity,

                fit: BoxFit.cover,

              ),

            ),

            SizedBox(height: 25),

            Text(

              widget.product.productName,

              style: TextStyle(

                fontSize: 24,

                fontWeight: FontWeight.bold,

              ),

            ),

            SizedBox(height: 10),

            Text(

              "\$${widget.product.price}",

              style: TextStyle(

                fontSize: 22,

                color: Colors.green,

                fontWeight: FontWeight.bold,

              ),

            ),

            SizedBox(height: 18),

            Row(

              children: [

                CircleAvatar(

                  radius: 18,

                  backgroundColor: Colors.green.shade100,

                  child: Icon(

                    Icons.store,

                    color: Colors.green,

                    size: 20,

                  ),

                ),

                SizedBox(width: 12),

                Column(

                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(

                      "Sold By",

                      style: TextStyle(

                        color: Colors.grey,

                        fontSize: 13,

                      ),

                    ),
                    SizedBox(height: 20),

                    Text(

                      widget.product.sellerName,

                      style: TextStyle(

                        fontSize: 17,

                        fontWeight: FontWeight.bold,

                      ),

                    ),

                  ],

                ),

              ],

            ),
            SizedBox(height: 20),
            Text(

              "Description",

              style: TextStyle(

                fontSize: 18,

                fontWeight: FontWeight.bold,

              ),

            ),

            SizedBox(height: 10),


            Text(

              widget.product.description,

              style: TextStyle(

                fontSize: 16,

              ),

            ),

            SizedBox(height: 25),

            Text(

              "Stock : ${widget.product.stock}",

              style: TextStyle(

                fontWeight: FontWeight.bold,

              ),

            ),

          ],

        ),

      ),

    );

  }

}