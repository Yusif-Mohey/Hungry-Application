import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/auth/data/auth_repo.dart';
import 'package:hungry/features/auth/data/user_model.dart';
import 'package:hungry/features/home/data/models/product_model.dart';
import 'package:hungry/features/home/data/repo/product_repo.dart';
import 'package:hungry/features/home/widgets/card_item.dart';
import 'package:hungry/features/home/widgets/food_category.dart';
import 'package:hungry/features/home/widgets/search_filed.dart';
import 'package:hungry/features/home/widgets/user_header.dart';
import 'package:hungry/features/product/view/product_details_view.dart';
import 'package:hungry/shared/custom_snack_bar.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List category = ['All', 'Combo', 'Sliders', 'Classic', 'Hot'];
  int selectedIndex = 0;

  final TextEditingController searchController = TextEditingController();

  List<ProductModel>? products;
  List<ProductModel>? filteredProducts;

  AuthRepo authRepo = AuthRepo();

  ProductRepo productRepo = ProductRepo();

  UserModel? userModel;

  Future<void> getProfileData() async {
    try {
      final user = await authRepo.getProfileData();
      if (mounted) {
        setState(() {
          userModel = user;
        });
      }
    } catch (e) {
      String errorMsg = 'Error in Profile';
      if (e is ApiError) {
        errorMsg = e.message;
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
      }
    }
  }

  Future<void> getProducts() async {
    try {
      final res = await productRepo.getProducts();
      print('Products loaded: ${res.length}');
      if (mounted) {
        setState(() {
          filteredProducts = res;
          products = res;
        });
      }
    } on Exception catch (e) {
      print('Error loading products: $e');
    }
  }

  @override
  void initState() {
    getProducts();
    getProfileData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: products == null,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: CustomScrollView(
                slivers: [
                  //app bar with user header + search field
                  SliverAppBar(
                    elevation: 0,
                    pinned: true,
                    floating: false,
                    scrolledUnderElevation: 0,
                    backgroundColor: Colors.white,
                    automaticallyImplyLeading: false,
                    toolbarHeight: 135,
                    flexibleSpace: Padding(
                      padding: EdgeInsetsGeometry.all(0),
                      child: Column(
                        children: [
                          UserHeader(
                            name: userModel?.name ?? 'Guest',
                            image: userModel?.image ?? '',
                          ),
                          Gap(10),
                          SearchFiled(
                            onChanged: (value) {
                              final val = value.toLowerCase();
                              setState(() {
                                products = filteredProducts
                                    ?.where(
                                      (p) => p.name.toLowerCase().contains(val),
                                    )
                                    .toList();
                              });
                            },
                            searchController: searchController,
                          ),
                        ],
                      ),
                    ),
                  ),

                  //Food categories
                  FoodCategory(
                    category: category,
                    selectedIndex: selectedIndex,
                  ),

                  //Grid of food items
                  SliverPadding(
                    padding: EdgeInsetsGeometry.only(top: 30, bottom: 10),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                        childCount: products?.length ?? 6,
                        (context, index) {
                          final product = products?[index];
                          if (product == null) {
                            return CupertinoActivityIndicator();
                          }
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProductDetailsView(
                                    productImage: product.image,
                                    productId: product.id,
                                    productPrice: product.price,
                                  ),
                                ),
                              );
                            },
                            child: CardItem(
                              image: product.image,
                              title: product.name,
                              description: product.desc,
                              rate: product.rating,
                            ),
                          );
                        },
                      ),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.72,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
