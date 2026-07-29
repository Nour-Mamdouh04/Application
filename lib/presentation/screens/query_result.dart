import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:velora/core/local_storage/base_local_storage.dart';
import 'package:velora/injection_container.dart';
import 'package:velora/presentation/cubit/categories_cubit.dart';
import '../../app/rounting/routes.dart';
import '../../core/network/api/api_services.dart';
import '../../core/utils/app_theme_cubit.dart';
import '../../core/utils/app_theme_state.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';

class QueryResult extends StatefulWidget {
  QueryResult({
    super.key,
    this.email,
    required this.localStorage,
    this.emailNew,
  });

  final String? email;
  final BaseLocalStorage localStorage;
  String? emailNew;
  @override
  State<QueryResult> createState() => _QueryResultState();
}

class _QueryResultState extends State<QueryResult> {
  final ApiServices apiService = ApiServices();

  final List<String> categories = [
    "All",
    "Women",
    "Men",
    "Summer",
    "Fresh",
    "Luxury",
  ];

  @override
  void initState() {
    super.initState();
    loadEmail();
    context.read<HomeCubit>().getProducts();
    getIt<CategoriesCubit>().getCategories();
  }

  Future<void> loadEmail() async {
    widget.emailNew = await widget.localStorage.getString("email");
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          "VELORA",
          style: TextStyle(
            fontFamily: "DMSans",
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Color(0xff7D6A42),
            letterSpacing: 2,
          ),
        ),
        actions: [
          BlocBuilder<AppThemeCubit, AppThemeState>(
            builder: (context, state) {
              return IconButton(
                onPressed: () {
                  context.read<AppThemeCubit>().toggleTheme();
                },
                icon: Icon(
                  state.isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                ),
              );
            },
          ),
        ],
      ),

      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return switch (state) {
            ProductsLoadingState() => const Center(
              child: CircularProgressIndicator(),
            ),

            ProductsFailureState(:final message) => Center(
              child: Text(
                message,
                style: const TextStyle(color: Colors.red, fontSize: 18),
              ),
            ),

            ProductsSuccessState(:final response) => SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FutureBuilder<String?>(
                            future: widget.localStorage.getString("email"),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const CircularProgressIndicator();
                              }
                              final email = snapshot.data;
                              return Text(
                                "Hello, ${email ?? "User"}",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontFamily: "DMSans",
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Find your perfect fragrance",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: Color(0xffE6D7B8),
                        child: Icon(
                          Icons.person,
                          color: Color.fromARGB(255, 175, 152, 103),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 25),
                  TextField(
                    decoration: InputDecoration(
                      hintText: "Search perfumes...",
                      fillColor: const Color(0xffE6D7B8),
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  SizedBox(
                    height: 190,
                    child: PageView(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              "lib/core/utils/assets/images/banner_1.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              "lib/core/utils/assets/images/banner_2.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              "lib/core/utils/assets/images/banner_3.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    "Categories",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    height: 45,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xffE6D7B8),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Center(
                            child: Text(
                              categories[index],
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    "Best Sellers",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    height: 270,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: response.items.length > 5
                          ? 5
                          : response.items.length,
                      itemBuilder: (context, index) {
                        final product = response.items[index];
                        return GestureDetector(
                          onTap: () {
                            context.pushNamed(
                              Routes.productDetailsScreen,
                              queryParameters: {"id": product.id},
                            );
                          },
                          child: Container(
                            width: 180,
                            margin: const EdgeInsets.only(right: 16),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(149, 216, 188, 133),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: Image.network(
                                        product.coverPictureUrl,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        loadingBuilder:
                                            (context, child, loadingProgress) {
                                              if (loadingProgress == null)
                                                return child;
                                              return Center(
                                                child:
                                                    CircularProgressIndicator(
                                                      color: Color(0xff7D6A42),
                                                      backgroundColor: Color(
                                                        0xffE6D7B8,
                                                      ),
                                                      strokeWidth: 3,
                                                    ),
                                              );
                                            },
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            color: const Color(0xffF8F5EF),
                                            child: const Center(
                                              child: Icon(
                                                Icons
                                                    .image_not_supported_outlined,
                                                color: Color(0xff7D6A42),
                                                size: 40,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    product.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 18,
                                      ),
                                      SizedBox(width: 4),
                                      Text(product.rating.toString()),
                                    ],
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    "${product.price} EGP",
                                    style: TextStyle(
                                      color: Color(0xff6A5535),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 35),
                  Text(
                    "All Products",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 15),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: response.items.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 18,
                          crossAxisSpacing: 18,
                          childAspectRatio: .62,
                        ),
                    itemBuilder: (context, index) {
                      final product = response.items[index];
                      return GestureDetector(
                        onTap: () {
                          context.pushNamed(
                            Routes.productDetailsScreen,
                            queryParameters: {"id": product.id},
                          );
                        },
                        child: Card(
                          color: Color.fromARGB(255, 247, 238, 219),
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(15),
                                    child: Image.network(
                                      product.coverPictureUrl,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                            if (loadingProgress == null)
                                              return child;
                                            return Center(
                                              child: CircularProgressIndicator(
                                                color: Color(0xff7D6A42),
                                                backgroundColor: Color(
                                                  0xffE6D7B8,
                                                ),
                                                strokeWidth: 3,
                                              ),
                                            );
                                          },
                                      errorBuilder: (context, error, stackTrace) {
                                        return Container(
                                          color: const Color(0xffF8F5EF),
                                          child: const Center(
                                            child: Icon(
                                              Icons
                                                  .image_not_supported_outlined,
                                              color: Color(0xff7D6A42),
                                              size: 40,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  product.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  product.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "${product.price} EGP",
                                      style: TextStyle(
                                        color: Color(0xff6A5535),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xff7D6A42),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(6),
                                        child: Icon(
                                          Icons.shopping_cart_outlined,
                                          color: Colors.white,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            _ => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}
