import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:uuid/uuid.dart';

import '../model/cart_model.dart';
import '../model/order_item_model.dart';
import '../model/order_model.dart';
import '../services/order_service.dart';
import 'order_repository.dart' as service;

class OrderRepository {

  final OrderService service = OrderService();
  final FirebaseFirestore firestore = FirebaseFirestore.instance;


  Future<Map<String, List<OrderItemModel>>> groupItemsBySeller(

      List<OrderItemModel> items)
  async {

    Map<String, List<OrderItemModel>> groupedItems = {};

    for (OrderItemModel item in items) {

      if (groupedItems.containsKey(item.sellerId)) {

        groupedItems[item.sellerId]!.add(item);

      } else {

        groupedItems[item.sellerId] = [item];

      }

    }

    return groupedItems;

  }


  double calculateTotal(

      List<OrderItemModel> items) {

    double total = 0;

    for (OrderItemModel item in items) {

      total += item.price * item.quantity;

    }

    return total;

  }

  List<OrderItemModel> convertCartToOrderItems(
      List<CartModel> cartItems) {

    return cartItems.map((cart) {

      return OrderItemModel(
        productId: cart.productId,
        productName: cart.productName,
        imageUrl: cart.imageUrl,
        price: cart.price,
        quantity: cart.quantity,
        sellerId: cart.sellerId,
      );

    }).toList();

  }


  Stream<List<OrderModel>> getBuyerOrders() {

    String buyerId =
        FirebaseAuth.instance.currentUser!.uid;

    return service
        .getBuyerOrders(buyerId)
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return OrderModel.fromMap(

          doc.data() as Map<String, dynamic>,

        );

      }).toList();

    });

  }




  Future<void> placeMultiSellerOrder({
    required List<OrderItemModel> items,
    required String buyerName,
    required String buyerPhone,
    required String city,
    required String address,
    required String postalCode,
  }) async {
    Map<String, List<OrderItemModel>> groupedItems =
    await groupItemsBySeller(items);

    for (var entry in groupedItems.entries) {
      String sellerId = entry.key;

      List<OrderItemModel> sellerItems = entry.value;

      double subtotal = calculateTotal(sellerItems);

      double deliveryFee = 10;

      double total = subtotal + deliveryFee;

      String orderId = const Uuid().v4();

      OrderModel order = OrderModel(
        orderId: orderId,
        buyerId: FirebaseAuth.instance.currentUser!.uid,
        sellerId: sellerId,
        buyerName: buyerName,
        buyerPhone: buyerPhone,
        city: city,
        address: address,
        postalCode: postalCode,
        subtotal: subtotal,
        deliveryFee: deliveryFee,
        total: total,
        paymentMethod: "Cash On Delivery",
        status: "Pending",
        createdAt: Timestamp.now(),
        items: sellerItems,
      );

      await service.placeOrder(order);

      await service.addOrderItems(
        orderId: orderId,
        items: sellerItems,
      );
    }
  }
}










