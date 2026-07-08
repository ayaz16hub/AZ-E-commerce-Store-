import 'package:cloud_firestore/cloud_firestore.dart';
import 'order_item_model.dart';

class OrderModel {
  String orderId;
  String buyerId;
  String sellerId;

  String buyerName;
  String buyerPhone;

  String city;
  String address;
  String postalCode;

  double subtotal;
  double deliveryFee;
  double total;

  String paymentMethod;
  String status;
  List<OrderItemModel> items;

  Timestamp createdAt;


  OrderModel({

    required this.orderId,
    required this.buyerId,
    required this.sellerId,

    required this.buyerName,
    required this.buyerPhone,

    required this.city,
    required this.address,
    required this.postalCode,

    required this.subtotal,
    required this.deliveryFee,
    required this.total,

    required this.paymentMethod,
    required this.status,
    required this.items,

    required this.createdAt,


  });

  Map<String,dynamic> toMap(){

    return{

      "orderId":orderId,
      "buyerId":buyerId,
      "sellerId":sellerId,

      "buyerName":buyerName,
      "buyerPhone":buyerPhone,

      "city":city,
      "address":address,
      "postalCode":postalCode,

      "subtotal":subtotal,
      "deliveryFee":deliveryFee,
      "total":total,

      "paymentMethod":paymentMethod,
      "status":status,
      "items": items.map((e) => e.toMap()).toList(),

      "createdAt":createdAt,

    };

  }

  factory OrderModel.fromMap(Map<String,dynamic> map){

    return OrderModel(

      orderId: map["orderId"],
      buyerId: map["buyerId"],
      sellerId: map["sellerId"],

      buyerName: map["buyerName"],
      buyerPhone: map["buyerPhone"],

      city: map["city"],
      address: map["address"],
      postalCode: map["postalCode"],

      subtotal: (map["subtotal"] as num).toDouble(),
      deliveryFee: (map["deliveryFee"] as num).toDouble(),
      total: (map["total"] as num).toDouble(),

      paymentMethod: map["paymentMethod"],
      status: map["status"],

      createdAt: map["createdAt"],

      items: (map["items"] as List)

          .map((e) => OrderItemModel.fromMap(e))

          .toList(),

    );

  }

}