import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/model/product_model.dart';

import '../model/cart_model.dart';
import '../services/cart_service.dart';

class CartRepository {

  final CartService service =
  CartService();

  Future<void> addToCart(

      ProductModel product) async {

    QuerySnapshot snapshot =
    await service.checkProduct(
      product.productId,
    );

    if(snapshot.docs.isNotEmpty){

      var doc=snapshot.docs.first;

      int quantity=doc["quantity"];

      await service.updateQuantity(

        cartId: doc.id,

        quantity: quantity+1,

      );

    }

    else{

      CartModel cart=CartModel(

        cartId: Uuid().v4(),

        productId: product.productId,

        sellerId: product.sellerId,

        productName: product.productName,

        imageUrl: product.imageUrl,

        price: product.price,

        quantity: 1,

        stock: product.stock,

        createdAt: Timestamp.now(),

      );

      await service.addCart(cart);

    }

  }

  Stream<List<CartModel>> getCartItems(){

    return service.getCart().map((snapshot){

      return snapshot.docs.map((doc){

        return CartModel.fromMap(
          doc.data() as Map<String,dynamic>,
        );

      }).toList();

    });

  }


  Future<List<CartModel>> getCartItemsOnce() async {

    final snapshot = await service.getCart().first;

    return snapshot.docs.map((doc) {

      return CartModel.fromMap(
        doc.data() as Map<String, dynamic>,
      );

    }).toList();

  }


  Future<void> clearCart() async {

    await service.clearCart();

  }


  Future<void> increaseQuantity(CartModel cart) async {

    await service.increaseQuantity(

      cartId: cart.cartId,

      quantity: cart.quantity,

    );

  }


  Future<void> decreaseQuantity(CartModel cart) async {

    await service.decreaseQuantity(

      cartId: cart.cartId,

      quantity: cart.quantity,

    );

  }


  Future<void> deleteCartItem(String cartId) async {

    await service.deleteItem(cartId);

  }

}