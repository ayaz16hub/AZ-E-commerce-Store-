import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/order_item_model.dart';
import '../model/order_model.dart';

class OrderService {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<void> placeOrder(OrderModel order) async {

    await firestore
        .collection("orders")
        .doc(order.orderId)
        .set(order.toMap());

  }


  Future<void> addOrderItems({

    required String orderId,

    required List<OrderItemModel> items,

  }) async {

    for (OrderItemModel item in items) {

      await firestore

          .collection("orders")

          .doc(orderId)

          .collection("items")

          .doc(item.productId)

          .set(item.toMap());

    }

  }



  Stream<QuerySnapshot> getSellerOrders(String sellerId) {

    return firestore

        .collection("orders")

        .where(
      "sellerId",
      isEqualTo: sellerId,
    )

        .orderBy(
      "createdAt",
      descending: true,
    )

        .snapshots();

  }


  Stream<QuerySnapshot> getOrderItems(String orderId) {

    return firestore

        .collection("orders")

        .doc(orderId)

        .collection("items")

        .snapshots();

  }



  Future<void> updateOrderStatus({

    required String orderId,

    required String status,

  }) async {

    await firestore

        .collection("orders")

        .doc(orderId)

        .update({

      "status": status,

    });

  }


  Stream<QuerySnapshot> getBuyerOrders(String buyerId) {

    return firestore
        .collection("orders")
        .where("buyerId", isEqualTo: buyerId)
        .orderBy("createdAt", descending: true)
        .snapshots();

  }

}