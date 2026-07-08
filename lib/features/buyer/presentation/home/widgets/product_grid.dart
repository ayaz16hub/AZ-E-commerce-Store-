import 'package:az_store/features/buyer/presentation/home/widgets/product_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import '../../../../../core/model/product_model.dart';
import '../../../../seller/data/repositories/product_repository.dart';
class ProductGrid extends StatelessWidget {

  ProductGrid({super.key});

  final ProductRepository repository =
  ProductRepository();

  @override
  Widget build(BuildContext context) {
    ProductRepository repository =
    ProductRepository();

    return StreamBuilder<List<ProductModel>>(

      stream: repository.getProducts(),

      builder: (context, snapshot) {
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if (!snapshot.hasData ||
            snapshot.data!.isEmpty) {
          return Center(

            child: Padding(

              padding: EdgeInsets.all(30),

              child: Text(
                "No Products Found",
              ),

            ),

          );
        }

        List<ProductModel> products =
        snapshot.data!;

        return GridView.builder(

          shrinkWrap: true,

          physics:
          NeverScrollableScrollPhysics(),

          padding:
          EdgeInsets.symmetric(horizontal: 20),

          itemCount: products.length,

          gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(

            crossAxisCount: 2,

            crossAxisSpacing: 15,

            mainAxisSpacing: 15,

            childAspectRatio: .63,

          ),

          itemBuilder: (context, index) {
            return ProductCard(

              product: products[index],

              onTap: () {},

            );
          },

        );
      },

    );
  }
}