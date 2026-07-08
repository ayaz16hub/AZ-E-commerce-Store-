import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/model/product_model.dart';
import '../services/product_service.dart';
import '../services/cloudinary_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductRepository {

  final CloudinaryService cloudinaryService = CloudinaryService();
  final ProductService productService = ProductService();


  Stream<List<ProductModel>> getProducts() {

    return productService
        .getProducts()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return ProductModel.fromMap(

          doc.data() as Map<String, dynamic>,

        );

      }).toList();

    });

  }


  Stream<List<ProductModel>> getSellerProducts() {

    String sellerId =
        FirebaseAuth.instance.currentUser!.uid;

    return productService
        .getSellerProducts(sellerId)
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return ProductModel.fromMap(

          doc.data() as Map<String, dynamic>,

        );

      }).toList();

    });

  }


  Future<void> addProduct({

    required File image,

    required String productName,

    required String description,

    required String category,

    required double price,

    required int stock,

  }) async {

    String imageUrl = await cloudinaryService.uploadImage(image);

    String productId = Uuid().v4();

    String sellerId = FirebaseAuth.instance.currentUser!.uid;
    DocumentSnapshot sellerDoc = await FirebaseFirestore.instance
        .collection("users")
        .doc(sellerId)
        .get();

    String sellerName = sellerDoc["name"];

    ProductModel product = ProductModel(


      productId: productId,

      sellerId: sellerId,

      productName: productName,

      description: description,

      category: category,

      price: price,

      stock: stock,

      imageUrl: imageUrl,

      createdAt: Timestamp.now(),
      sellerName: sellerName,

    );

    await productService.addProduct(product);

  }

  Future<void> deleteProduct(String productId) async {

    await productService.deleteProduct(productId);

  }

}