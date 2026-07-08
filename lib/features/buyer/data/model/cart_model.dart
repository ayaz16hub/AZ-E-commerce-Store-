import 'package:cloud_firestore/cloud_firestore.dart';

class CartModel {

  String cartId;
  String productId;
  String sellerId;

  String productName;
  String imageUrl;

  double price;

  int quantity;
  int stock;

  Timestamp createdAt;

  CartModel({

    required this.cartId,
    required this.productId,
    required this.sellerId,

    required this.productName,
    required this.imageUrl,

    required this.price,

    required this.quantity,
    required this.stock,

    required this.createdAt,

  });

  Map<String,dynamic> toMap(){

    return{

      "cartId":cartId,
      "productId":productId,
      "sellerId":sellerId,

      "productName":productName,
      "imageUrl":imageUrl,

      "price":price,

      "quantity":quantity,
      "stock":stock,

      "createdAt":createdAt,

    };

  }

  factory CartModel.fromMap(Map<String,dynamic> map){

    return CartModel(

      cartId: map["cartId"],

      productId: map["productId"],

      sellerId: map["sellerId"],

      productName: map["productName"],

      imageUrl: map["imageUrl"],

      price: (map["price"] as num).toDouble(),

      quantity: map["quantity"],

      stock: map["stock"],

      createdAt: map["createdAt"],

    );

  }

}