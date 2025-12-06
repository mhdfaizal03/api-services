import 'package:flutter/material.dart';
import 'Product_api_services.dart';
import 'Product_details_page.dart';
import 'Product_model.dart';

class ProductsUi extends StatefulWidget {
  ProductsUi({super.key});

  @override
  State<ProductsUi> createState() => _ProductsUiState();
}

class _ProductsUiState extends State<ProductsUi> {
  List<Product> products = [];
  List<Product> filteredProducts = []; // For search and category filtering
  bool isLoading = false;

  final TextEditingController _searchController = TextEditingController();

  int selectIndex = 0;

  List<String> category = ["All"]; // will fill the rest from API

  void getAllProducts() async {
    try {
      setState(() {
        isLoading = true;
      });
      final data = await ProductApi().fetchProducts();
      setState(() {
        products = data;
        filteredProducts = data;

        // 🔹 Build unique categories from the products list
        final Set<String> uniqueCats = {};

        for (final p in products) {
          if (p.category != null && p.category!.isNotEmpty) {
            uniqueCats.add(p.category!);
          }
        }

        // "All" + sorted unique categories (optional: sort)
        category = ["All", ...uniqueCats.toList()..sort()];
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error fetching products: $e')));
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getAllProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.room_rounded)),
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 80,
        automaticallyImplyLeading: false,
        title: Padding(
          padding: EdgeInsets.only(top: 10),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 45,
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.grey.shade300),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey.shade500),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextFormField(
                          onChanged: (value) {
                            setState(() {
                              filteredProducts = products.where((item) {
                                final title = item.title?.toLowerCase() ?? "";
                                final search = value.toLowerCase();
                                final category =
                                    item.category?.toLowerCase() ?? "";
                                return title.contains(search) ||
                                    category.contains(
                                      search,
                                    ); // search in title
                              }).toList();
                            });
                          },
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Search products...",
                            hintStyle: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 15),
              Icon(
                Icons.shopping_cart_outlined,
                color: Colors.black87,
                size: 28,
              ),
            ],
          ),
        ),
      ),
      body: isLoading
          ? LinearProgressIndicator()
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.all(10),
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.09),
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: AssetImage(
                          "assets/Gemini_Generated_Image_erpnh2erpnh2erpn.png",
                        ),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: List.generate(category.length, (index) {
                        return _category(category[index], () {
                          setState(() {
                            selectIndex = index;
                            if (category[index] == "All") {
                              filteredProducts = products;
                              return;
                            }
                            filteredProducts = products.where((item) {
                              final itemCategory =
                                  item.category?.toLowerCase() ?? "";
                              final selectedCategory = category[index]
                                  .toLowerCase();
                              return itemCategory == selectedCategory;
                            }).toList(); //Category filter
                          });
                        }, index);
                      }),
                    ),
                  ),
                  SizedBox(height: 30),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      "Trending Products",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  // Grid view of products
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: filteredProducts.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 270,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemBuilder: (context, index) {
                      final discountPrice =
                          (filteredProducts[index].price != null &&
                              filteredProducts[index].discountPercentage !=
                                  null)
                          ? filteredProducts[index].price! *
                                (1 -
                                    (filteredProducts[index]
                                            .discountPercentage! /
                                        100))
                          : null;
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetails(
                                discountPrice: discountPrice!.toStringAsFixed(
                                  2,
                                ),
                                product: filteredProducts[index],
                              ),
                            ),
                          );
                        },
                        child: _productCard(
                          index,
                          discountPrice!.toStringAsFixed(2),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
    );
  }

  // beauty, fragrances, furniture, groceries
  Widget _category(String text, Function()? ontap, int index) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 7),
        margin: EdgeInsets.only(right: 6),
        decoration: BoxDecoration(
          color: selectIndex == index
              ? Color(0xff5A64B8)
              : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(70),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: selectIndex == index ? Colors.white : Colors.black87,
              fontSize: 16,
              fontWeight: selectIndex == index
                  ? FontWeight.w600
                  : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  // CHANGES NEED HERE
  // listview item
  Widget _productCard(int index, String discountPrice) {
    final p = filteredProducts[index];
    final imageUrl = (p.images != null && p.images!.isNotEmpty)
        ? p.images![0]
        : "https://via.placeholder.com/300";
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: Hero(
              tag: 'pimage${p.id}',
              createRectTween: (begin, end) =>
                  RectTween(begin: begin, end: end),
              transitionOnUserGestures: true,

              child: Image.network(
                imageUrl,
                height: 130,
                width: double.infinity,
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.title ?? "No Title",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 3),
                Text(
                  p.category ?? "Category",
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      p.price != null
                          ? '\$${p.price!.toStringAsFixed(2)}'
                          : '\$0.00',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xff5A64B8),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 10),

                    Text(
                      p.price != null ? '\$$discountPrice' : '\$0.00',
                      style: TextStyle(
                        decoration: TextDecoration.lineThrough,
                        decorationColor: const Color.fromARGB(255, 234, 80, 46),
                        fontSize: 13,
                        color: const Color.fromARGB(255, 234, 80, 46),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3),
                Row(
                  children: [
                    ...List.generate(5, (i) {
                      double rate = p.rating?.toDouble() ?? 0.0;

                      if (rate >= i + 1) {
                        return Icon(Icons.star, color: Colors.amber, size: 16);
                      } else if (rate > i && rate < i + 1) {
                        return Icon(
                          Icons.star_half,
                          color: Colors.amber,
                          size: 16,
                        );
                      } else {
                        return Icon(
                          Icons.star_border,
                          color: Colors.amber,
                          size: 16,
                        );
                      }
                    }), //Rating stars
                    SizedBox(width: 4),
                    Text(
                      p.rating?.toString() ?? "0.0",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Text(
                  (p.stock ?? 0) > 10 ? "In Stock" : "Low Stock",
                  style: TextStyle(
                    color: (p.stock ?? 0) > 20 ? Colors.green : Colors.orange,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
