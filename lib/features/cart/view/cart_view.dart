import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry/features/cart/widgets/cart_item.dart';
import 'package:hungry/features/checkout/view/check_out_view.dart';
import 'package:hungry/features/product/data/models/cart_model.dart';
import 'package:hungry/features/product/data/repo/cart_repo.dart';
import 'package:hungry/shared/bottom_total_pricing.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  int itemCount = 2;
  late List<int> quantities;

  bool isLoadingItems = false;
  bool isLoadingRemove = false;

  CartRepo cartRepo = CartRepo();
  GetCartResponse? cartResponse;

  Future<void> getCartData() async {
    try {
      if (!mounted) return;
      setState(() => isLoadingItems = true);

      final res = await cartRepo.getCartItems();
      setState(() {
        cartResponse = res;
        itemCount = res?.cartData.items.length ?? 0;
        isLoadingItems = false;
        quantities = List.generate(itemCount, (_) => 1);
      });
      if (cartResponse != null) {
        // Handle the cart data as needed
        print(
          "Cart fetched successfully: ${cartResponse!.cartData.items.length} items",
        );
      }
    } catch (e) {
      setState(() => isLoadingItems = false);

      print("Error fetching cart items: $e");
    }
  }

  Future<void> deleteCartItem(int itemId) async {
    try {
      setState(() => isLoadingRemove = true);
      await cartRepo.deleteCartItem(itemId);
      print("Item with ID $itemId deleted successfully.");
      // Optionally, refresh the cart data after deletion
      getCartData();
      setState(() => isLoadingRemove = false);
    } catch (e) {
      setState(() => isLoadingRemove = false);
      print("Error deleting item with ID $itemId: $e");
    }
  }

  @override
  void initState() {
    getCartData();
    super.initState();
  }

  void increment(int index) {
    setState(() {
      quantities[index]++;
    });
  }

  void decrement(int index) {
    setState(() {
      if (quantities[index] > 1) {
        quantities[index]--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoadingItems
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 20.0,
                  ),
                  child: ListView.builder(
                    physics: NeverScrollableScrollPhysics(),

                    itemBuilder: (context, index) {
                      if (cartResponse == null)
                        return CupertinoActivityIndicator(color: Colors.white);
                      final item = cartResponse!.cartData.items[index];
                      // if (item == null ) {
                      //   return SnackBar(content: customSnack("Item not found"));
                      // }
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12.5),
                        child: CartItem(
                          imageUrl: item.image,
                          title: item.name,
                          description: 'Spicy level: ${item.spicy}',
                          quantity: quantities[index],
                          onRemove: () {
                            deleteCartItem(item.itemId);
                          },
                          isLoading: isLoadingRemove,
                          onDecrement: () => decrement(index),
                          onIncrement: () => increment(index),
                        ),
                      );
                    },
                    itemCount: itemCount,
                    shrinkWrap: true,
                  ),
                ),
              ),
            ),

      bottomSheet: BottomTotalPricing(
        totalPrice: cartResponse?.cartData.totalPrice ?? '0.00',
        btnText: 'Check out',
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) {
                return CheckOutView(
                  orderPrice: cartResponse?.cartData.totalPrice ?? '0.00',
                );
              },
            ),
          );
        },
      ),
    );
  }
}
