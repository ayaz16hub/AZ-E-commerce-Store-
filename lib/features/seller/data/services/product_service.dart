import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/model/product_model.dart';

class ProductService {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<void> addProduct(ProductModel product) async {

    await firestore
        .collection("products")
        .doc(product.productId)
        .set(product.toMap());

  }

  Stream<QuerySnapshot> getProducts() {

    return firestore
        .collection("products")
        .orderBy("createdAt", descending: true)
        .snapshots();

  }


  Stream<QuerySnapshot> getSellerProducts(String sellerId) {

    return firestore
        .collection("products")
        .where(
      "sellerId",
      isEqualTo: sellerId,
    )
        .snapshots();

  }

  Future<void> deleteProduct(String productId) async {

    await firestore
        .collection("products")
        .doc(productId)
        .delete();

  }


}
