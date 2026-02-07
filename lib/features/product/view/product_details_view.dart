import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/home/data/models/topping_model.dart';
import 'package:hungry/features/home/data/repo/product_repo.dart';
import 'package:hungry/features/product/data/models/cart_model.dart';
import 'package:hungry/features/product/data/repo/cart_repo.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/product/widgets/spicy_slider.dart';
import 'package:hungry/features/product/widgets/topping_card.dart';
import 'package:hungry/shared/bottom_total_pricing.dart';
import 'package:hungry/shared/custom_text.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({
    super.key,
    required this.productImage,
    required this.productId,
    required this.productPrice,
  });
  final String productImage, productPrice;
  final int productId;

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  List<int> selectedToppingsIndex = [];
  List<int> selectedOptionsIndex = [];
  double value = 0.2;

  List<ToppingModel>? toppings;
  List<ToppingModel>? options;

  bool isLoading = false;

  ProductRepo productRepo = ProductRepo();

  Future<void> getToppings() async {
    final res = await productRepo.getToppings();
    setState(() {
      toppings = res;
    });
  }

  Future<void> getOptions() async {
    final res = await productRepo.getOptions();
    setState(() {
      options = res;
    });
  }

  CartRepo cartRepo = CartRepo();

  @override
  void initState() {
    getToppings();
    getOptions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back),
        ),
      ),

      // Row of addtional product information
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SpicySlider(
                productImage: widget.productImage,
                value: value,
                onChanged: (newValue) {
                  setState(() {
                    value = newValue;
                  });
                },
              ),

              Gap(30),
              CustomText(text: 'Side Toppings', fontSize: 18),
              Gap(25),
              SingleChildScrollView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(toppings?.length ?? 4, (index) {
                    final topping = toppings?[index];
                    final id = topping?.id;
                    if (topping == null) return CupertinoActivityIndicator();
                    final isSelected =
                        id != null && selectedToppingsIndex.contains(id);
                    return Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: ToppingCard(
                        color: isSelected
                            ? Colors.green.withOpacity(0.6)
                            : AppColors.primary.withOpacity(0.1),
                        title: topping.name,
                        imageUrl: topping.image,
                        onAdd: () {
                          setState(() {
                            if (id == null) return;
                            if (isSelected) {
                              selectedToppingsIndex.remove(id);
                            } else {
                              selectedToppingsIndex.add(id);
                            }
                          });
                        },
                        // setState(() => selectedToppingIndex = index),
                      ),
                    );
                  }),
                ),
              ),
              Gap(70),
              CustomText(text: 'Side Options', fontSize: 18),
              Gap(25),
              SingleChildScrollView(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(options?.length ?? 4, (index) {
                    final option = options?[index];
                    final id = option?.id;

                    if (option == null) return CupertinoActivityIndicator();

                    final isSelected =
                        id != null && selectedOptionsIndex.contains(id);

                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ToppingCard(
                        color: isSelected
                            ? Colors.green.withOpacity(0.2)
                            : AppColors.primary.withOpacity(0.1),
                        imageUrl: option.image,
                        title: option.name,
                        onAdd: () {
                          setState(() {
                            if (id == null) return;
                            if (isSelected) {
                              selectedOptionsIndex.remove(id);
                            } else {
                              selectedOptionsIndex.add(id);
                            }
                          });
                        },
                        // setState(() => selectedToppingIndex = index),
                      ),
                    );
                  }),
                ),
              ),

              Gap(70),
            ],
          ),
        ),
      ),
      bottomSheet: BottomTotalPricing(
        totalPrice: widget.productPrice,
        btnText: 'Add to cart',
        widget: isLoading
            ? CupertinoActivityIndicator(color: Colors.white)
            : Icon(CupertinoIcons.cart_fill, color: Colors.white),
        onTap: () async {
          setState(() => isLoading = true);
          final cartItem = CartModel(
            productid: widget.productId,
            qyt: 1,
            spicy: value,
            toppings: selectedToppingsIndex,
            options: selectedOptionsIndex,
          );
          try {
            setState(() => isLoading = true);
            await cartRepo.addToCart(CartRequestModel(items: [cartItem]));
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Product added to cart ✅')));
            setState(() {
              selectedToppingsIndex.clear();
              selectedOptionsIndex.clear();
            });
            setState(() => isLoading = false);
          } catch (e) {
            setState(() => isLoading = false);
            final message = e is ApiError ? e.message : e.toString();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to add to cart: $message')),
            );
          }
        },
      ),
    );
  }
}
