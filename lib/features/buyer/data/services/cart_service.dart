import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/cart_model.dart';



class CartService {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  final String uid =
      FirebaseAuth.instance.currentUser!.uid;

  Future<void> addCart(CartModel cart) async {

    await firestore

        .collection("users")

        .doc(uid)

        .collection("cart")

        .doc(cart.cartId)

        .set(cart.toMap());

  }

  Future<QuerySnapshot> checkProduct(

      String productId) async {

    return await firestore

        .collection("users")

        .doc(uid)

        .collection("cart")

        .where(
      "productId",
      isEqualTo: productId,
    )

        .get();

  }

  Future<void> updateQuantity({

    required String cartId,

    required int quantity,

  }) async {

    await firestore

        .collection("users")

        .doc(uid)

        .collection("cart")

        .doc(cartId)

        .update({

      "quantity":quantity,

    });

  }


  Future<void> increaseQuantity({

    required String cartId,

    required int quantity,

  }) async {

    await firestore
        .collection("users")
        .doc(uid)
        .collection("cart")
        .doc(cartId)
        .update({

      "quantity": quantity + 1,

    });

  }




  Future<void> decreaseQuantity({

    required String cartId,

    required int quantity,

  }) async {

    if (quantity <= 1) {

      await deleteItem(cartId);

    } else {

      await firestore
          .collection("users")
          .doc(uid)
          .collection("cart")
          .doc(cartId)
          .update({

        "quantity": quantity - 1,

      });

    }

  }

  Future<void> deleteItem(

      String cartId) async {

    await firestore

        .collection("users")

        .doc(uid)

        .collection("cart")

        .doc(cartId)

        .delete();

  }

  Future<void> clearCart() async {

    final snapshot = await firestore
        .collection("users")
        .doc(uid)
        .collection("cart")
        .get();

    for (var doc in snapshot.docs) {

      await doc.reference.delete();

    }

  }

  Stream<QuerySnapshot> getCart() {

    return firestore

        .collection("users")

        .doc(uid)

        .collection("cart")

        .orderBy(
      "createdAt",
      descending: true,
    )

        .snapshots();

  }

}