import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {

  String productId;
  String sellerId;
  String productName;
  String description;
  String category;
  double price;
  int stock;
  String imageUrl;
  Timestamp createdAt;
  String sellerName;

  ProductModel({
    required this.productId,
    required this.sellerId,
    required this.productName,
    required this.description,
    required this.category,
    required this.price,
    required this.stock,
    required this.imageUrl,
    required this.createdAt,
    required this.sellerName
  });

  Map<String, dynamic> toMap() {

    return {

      "productId": productId,
      "sellerId": sellerId,
      "productName": productName,
      "description": description,
      "category": category,
      "price": price,
      "stock": stock,
      "imageUrl": imageUrl,
      "createdAt": createdAt,
      "sellerName": sellerName,


    };

  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {

    return ProductModel(

      productId: map["productId"],
      sellerId: map["sellerId"],
      productName: map["productName"],
      description: map["description"],
      category: map["category"],
      price: (map["price"] as num).toDouble(),
      stock: map["stock"],
      imageUrl: map["imageUrl"],
      createdAt: map["createdAt"],
      sellerName: map["sellerName"],

    );

  }

}