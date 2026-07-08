class OrderItemModel {

  String productId;
  String productName;
  String imageUrl;

  double price;

  int quantity;

  String sellerId;

  OrderItemModel({

    required this.productId,
    required this.productName,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    required this.sellerId,

  });

  Map<String,dynamic> toMap(){

    return{

      "productId":productId,
      "productName":productName,
      "imageUrl":imageUrl,
      "price":price,
      "quantity":quantity,
      "sellerId":sellerId,

    };

  }

  factory OrderItemModel.fromMap(Map<String,dynamic> map){

    return OrderItemModel(

      productId: map["productId"],
      productName: map["productName"],
      imageUrl: map["imageUrl"],
      price: (map["price"] as num).toDouble(),
      quantity: map["quantity"],
      sellerId: map["sellerId"],

    );

  }

}