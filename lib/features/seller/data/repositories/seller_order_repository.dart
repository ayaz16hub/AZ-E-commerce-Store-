import 'package:firebase_auth/firebase_auth.dart';


import '../../../buyer/data/model/order_item_model.dart';
import '../../../buyer/data/model/order_model.dart';
import '../../../buyer/data/services/order_service.dart';

class SellerOrderRepository {

  final OrderService service = OrderService();

  Stream<List<OrderModel>> getSellerOrders() {

    String sellerId =
        FirebaseAuth.instance.currentUser!.uid;

    return service

        .getSellerOrders(sellerId)

        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return OrderModel.fromMap(

          doc.data() as Map<String, dynamic>,

        );

      }).toList();

    });

  }

  Stream<List<OrderItemModel>> getOrderItems(

      String orderId) {

    return service

        .getOrderItems(orderId)

        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return OrderItemModel.fromMap(

          doc.data() as Map<String, dynamic>,

        );

      }).toList();

    });

  }



  Future<void> updateStatus({

    required String orderId,

    required String status,

  }) {

    return service.updateOrderStatus(

      orderId: orderId,

      status: status,

    );

  }

}