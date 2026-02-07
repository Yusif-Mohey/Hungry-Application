import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/core/network/api_services.dart';
import 'package:hungry/features/product/data/models/cart_model.dart';

class CartRepo {
  ApiServices apiServices = ApiServices();

  /// add to cart
  Future<void> addToCart(CartRequestModel cartData) async {
    try {
      await apiServices.post("/cart/add", cartData.toJson());
      return;
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  /// get cart items
  Future<GetCartResponse?> getCartItems() async {
    try {
      final response = await apiServices.get("/cart");
      if (response is ApiError) {
        print("API ERROR: ${response.message}");
        throw ApiError(message: response.message);
      }
      if (response == null) {
        throw ApiError(message: "No data found");
      }
      return GetCartResponse.fromJson(response);
    } catch (e) {
      throw ApiError(message: e.toString());
}
}

/// Delete Cart Item
Future<void> deleteCartItem(int itemId) async {
  try {
    final res = await apiServices.delete("/cart/remove/$itemId", {});
    if (res['code'] == 200 && res['data'] == null) {
      throw ApiError(message: res["message"]);
    }
  } catch (e) {
    throw ApiError(message: "Remove Item From Cart : ${e.toString()}");
  }
}
}
