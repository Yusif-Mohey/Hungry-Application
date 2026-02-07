class CartModel {
  final int productid, qyt;
  final double spicy;
  final List<int> toppings, options;
  CartModel({
    required this.productid,
    required this.qyt,
    required this.spicy,
    required this.toppings,
    required this.options,
  });

  Map<String, dynamic> toJson() => {
    "product_id": productid,
    "quantity": qyt,
    "spicy": spicy,
    "toppings": toppings,
    "side_options": options,
  };
}

class CartRequestModel {
  final List<CartModel> items;

  CartRequestModel({required this.items});

  Map<String, dynamic> toJson() => {
    "items": items.map((e) => e.toJson()).toList(),
  };
}

class GetCartResponse {
  final int code;
  final String meeage;
  CartData cartData;

  GetCartResponse({
    required this.code,
    required this.meeage,
    required this.cartData,
  });

  factory GetCartResponse.fromJson(Map<String, dynamic> json) =>
      GetCartResponse(
        code: json['code'] ?? 200,
        meeage: json['message']?.toString() ?? "",
        cartData: CartData.fromJson(json['data']),
      );
}

class CartData {
  final int id;
  final String totalPrice;
  final List<CartItemModel> items;
  CartData({required this.id, required this.totalPrice, required this.items});
  factory CartData.fromJson(Map<String, dynamic> json) => CartData(
    id: json['id'] ?? 0,
    totalPrice: json['total_price']?.toString() ?? "0",
    items: (json['items'] as List)
        .map((e) => CartItemModel.fromJson(e))
        .toList(),
  );
}

class CartItemModel {
  final int productId, itemId, quantity;
  final String name, image, price;
  final double spicy;
  // final List<CartToppings> toppings;
  // final List<CartOptions> options;
  CartItemModel({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
    required this.itemId,
    required this.image,
    required this.spicy,
    // required this.toppings, required this.options,
  });
  factory CartItemModel.fromJson(Map<String, dynamic> json) => CartItemModel(
    itemId: json['item_id'] ?? 0,
    productId: json['product_id'] ?? 0,
    name: json['name']?.toString() ?? "",
    image: json['image']?.toString() ?? "",
    quantity: json['quantity'] ?? 0,
    price: json['price']?.toString() ?? '0',
    spicy: double.tryParse(json['spicy'].toString()) ?? 0.0,
    // toppings: (json['toppings'] as List).map((e) => CartToppings.fromJson(e)).toList(),
    // options: (json['side_options'] as List).map((e) => CartOptions.fromJson(e)).toList(),
  );
}
      
      // class CartOptions {
      // }
      
      // class CartToppings {
      // }  
