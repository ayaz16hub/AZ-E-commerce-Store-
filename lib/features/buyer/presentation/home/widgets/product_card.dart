
import 'package:flutter/material.dart';
import '../../ product_details/product_details_screen.dart';
import '../../../../../core/constant/app_colors.dart';
import '../../../../../core/model/product_model.dart';




class ProductCard extends StatelessWidget {

  final ProductModel product;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(

      onTap: onTap,

      borderRadius: BorderRadius.circular(20),

      child: Container(

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.circular(20),

          boxShadow: [

            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),

          ],

        ),

        child: Padding(

          padding: EdgeInsets.all(12),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Expanded(

                child: Container(

                  width: double.infinity,

                  decoration: BoxDecoration(

                    color: Colors.grey.shade100,

                    borderRadius: BorderRadius.circular(15),

                  ),

                  child: ClipRRect(

                    borderRadius:
                    BorderRadius.circular(15),

                    child: Image.network(

                      product.imageUrl,

                      fit: BoxFit.cover,

                      width: double.infinity,

                    ),

                  ),

                ),

              ),

              SizedBox(height: 12),

              Text(

                product.productName,

                maxLines: 2,

                overflow: TextOverflow.ellipsis,

                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),

              ),

              SizedBox(height: 8),

              Row(
                children: [

                  Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 18,
                  ),

                  SizedBox(width: 5),

                  Text("4.8"),

                ],
              ),

              SizedBox(height: 8),

              Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Text(

                    "\$${product.price}",

                    style: TextStyle(

                      color: AppColors.primary,

                      fontWeight: FontWeight.bold,

                      fontSize: 18,

                    ),

                  ),

                  Container(

                    decoration: BoxDecoration(

                      color: AppColors.primary,

                      borderRadius: BorderRadius.circular(10),

                    ),

                    child: IconButton(

                      onPressed: (){

                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder:(_)=>ProductDetailsScreen(

                              product: product,

                            ),

                          ),

                        );

                      },

                      icon: Icon(
                        Icons.add_shopping_cart,
                        color: Colors.white,
                      ),

                    ),

                  ),

                ],

              )

            ],

          ),

        ),

      ),

    );

  }

}