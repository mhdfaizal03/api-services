import 'package:flutter/material.dart';
import 'package:products_app_with_api/Products/all_reviews.dart';

class ProductDetails extends StatefulWidget {
  String discountPrice;
  final product;
  ProductDetails({
    super.key,
    required this.product,
    required this.discountPrice,
  });

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int currentIndex = 0;
  final PageController _pageController = PageController();

  // Review Item Widget
  Widget _reviewItem({
    required String name,
    required String time,
    required int rating,
    required String review,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Row(
              children: List.generate(5, (index) {
                return Icon(
                  index < rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 18,
                );
              }),
            ),
          ],
        ),
        SizedBox(height: 4),
        Text(time, style: TextStyle(color: Colors.grey, fontSize: 13)),
        SizedBox(height: 8),
        Text(
          review,
          style: TextStyle(
            color: Colors.grey.shade800,
            fontSize: 14,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  //spec item= title on top, value below.
  Widget _specItem(String title, dynamic value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 13, color: Colors.grey)),
        SizedBox(height: 4),
        Text(
          value?.toString() ?? "N/A",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        height: 55,
        decoration: BoxDecoration(
          color: Color(0xff5A64B8),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 22),
              SizedBox(width: 8),
              Text(
                "Add to Cart",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Color(0xfff3f4f6),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(12, 12, 12, 8),
              child: Container(
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.black87),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          "Product Details",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.share, color: Colors.black87),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.black87,
                      ),
                      onPressed: () {},
                    ),
                    SizedBox(width: 6),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 400,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                // MAIN PAGEVIEW CAROUSEL
                                Expanded(
                                  child: PageView.builder(
                                    controller: _pageController,
                                    itemCount: widget.product.images.length,
                                    onPageChanged: (index) {
                                      setState(() {
                                        currentIndex = index;
                                      });
                                    },
                                    itemBuilder: (context, index) {
                                      final url =
                                          widget.product.images[index] ??
                                          "https://via.placeholder.com/300";
                                      return Center(
                                        child: Hero(
                                          tag: 'pimage${widget.product.id}',
                                          child: Image.network(
                                            url,
                                            // height: 180,
                                            // fit: BoxFit.contain,
                                            errorBuilder: (c, e, st) =>
                                                Image.network(
                                                  "https://via.placeholder.com/300",
                                                ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                SizedBox(height: 8),
                                // DOT INDICATORS
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(
                                    widget.product.images.length,
                                    (i) => AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                      ),
                                      width: currentIndex == i ? 10 : 8,
                                      height: currentIndex == i ? 10 : 8,
                                      decoration: BoxDecoration(
                                        color: currentIndex == i
                                            ? Color(0xff5A64B8)
                                            : Colors.grey.shade400,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 8),
                              ],
                            ),
                          ),
                          Positioned(
                            top: 14,
                            right: 13,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Color(0xff5A64B8),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "${widget.product.discountPercentage.ceil().toString()}% OFF",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),

                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   children: List.generate(5, (i) {
                      //     return Container(
                      //       margin: EdgeInsets.symmetric(horizontal: 4),
                      //       width: 8,
                      //       height: 8,
                      //       decoration: BoxDecoration(
                      //         color: i == 0
                      //             ? Color(0xff5A64B8)
                      //             : Colors.grey.shade400,
                      //         shape: BoxShape.circle,
                      //       ),
                      //     );
                      //   }),
                      // ),
                      _productInfoCard(),

                      SizedBox(height: 20),
                      _specificationsCard(),

                      SizedBox(height: 20),
                      _metaInformationCard(),

                      SizedBox(height: 20),
                      _reviewsCard(),

                      SizedBox(height: 20),
                      _availabilityCard(),

                      SizedBox(height: 90),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Product Info
  Widget _productInfoCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.product.title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 4),
          Text(
            widget.product.category ?? '',
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    "\$${widget.discountPrice}",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff5A64B8),
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    "\$${widget.product.price.toString()}",
                    style: TextStyle(
                      fontSize: 14,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: Colors.red,
                      fontWeight: FontWeight.w700,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),

              Flex(
                direction: Axis.horizontal,
                children: [
                  Row(
                    children: [
                      ...List.generate(5, (i) {
                        double rate = widget.product.rating ?? 0;

                        if (rate >= i + 1) {
                          return Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 16,
                          );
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
                      }),
                      SizedBox(width: 4),
                    ],
                  ),

                  Text(
                    widget.product.rating.toString(),
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 5),
          Text(
            '${widget.product.stock} items left in stock',
            style: TextStyle(
              color: widget.product.stock <= 10
                  ? Colors.redAccent
                  : Colors.green,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 14),

          Text(
            widget.product.description,
            style: TextStyle(
              color: Colors.grey.shade700,
              height: 1.4,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // Specifications
  Widget _specificationsCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Specifications",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 16),

          Row(
            children: [
              Expanded(child: _specItem("Brand", widget.product.brand)),
              Expanded(child: _specItem("SKU", widget.product.sku)),
            ],
          ),
          SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _specItem(
                  "Dimensions",
                  "${widget.product.dimensions.width.ceil()} x ${widget.product.dimensions.height.ceil()} x ${widget.product.dimensions.depth.ceil()} cm",
                ),
              ),
              Expanded(child: _specItem("Weight", "12 ml")),
            ],
          ),
          SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _specItem(
                  "Warranty",
                  "${widget.product.warrantyInformation}",
                ),
              ),
              Expanded(
                child: _specItem(
                  "Tag",
                  "${widget.product.tags.isNotEmpty ? widget.product.tags[0] : 'N/A'}",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Product Information (Bar&qr codes)
  Widget _metaInformationCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Product Information",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _specItem(
                  "Created At",
                  "${timeAgo(widget.product.meta.createdAt.toString())}",
                ),
              ),
              Expanded(
                child: _specItem(
                  "Updated At",
                  "${timeAgo(widget.product.meta.updatedAt.toString())}",
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _specItem("Barcode", widget.product.meta.barcode),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "QR Code",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    SizedBox(height: 6),
                    Container(
                      height: 90,
                      width: 90,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          "${widget.product.meta.qrCode}",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Reviews
  Widget _reviewsCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Reviews",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AllReviewsPage(
                        reviews: widget.product.reviews,
                        timeAgo: timeAgo,
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Color(0xff5A64B8)),
                  ),
                  child: Text(
                    "See all reviews",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff5A64B8),
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 16),
          Column(
            children: List.generate(2, (index) {
              return Column(
                children: [
                  _reviewItem(
                    name: widget.product.reviews[index].reviewerName,
                    time: timeAgo(
                      widget.product.reviews[index].date.toString(),
                    ),
                    rating: widget.product.reviews[index].rating,
                    review: widget.product.reviews[index].comment,
                  ),
                  SizedBox(height: 16),
                  if (index < 1) Divider(),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  // Availability & Delivery
  Widget _availabilityCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Availability & Delivery",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Icon(
                Icons.inventory_2_outlined,
                size: 22,
                color: Colors.grey.shade700,
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Availability:",
                    style: TextStyle(color: Color(0xff5A64B8)),
                  ),
                  Text(
                    "${widget.product.availabilityStatus}",
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 14),
          Row(
            children: [
              Icon(
                Icons.local_shipping_outlined,
                size: 22,
                color: Colors.grey.shade700,
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Standard Shipping:",
                    style: TextStyle(color: Color(0xff5A64B8)),
                  ),
                  Text(
                    "${widget.product.shippingInformation}",
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 14),
          Row(
            children: [
              Icon(
                Icons.chat_bubble_outline,
                size: 22,
                color: Colors.grey.shade700,
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Free Returns:",
                    style: TextStyle(color: Color(0xff5A64B8)),
                  ),
                  Text(
                    "Within 7 days of purchase",
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 8,
          offset: Offset(0, 3),
        ),
      ],
    );
  }

  String timeAgo(String isoTime) {
    DateTime date = DateTime.parse(isoTime);
    Duration diff = DateTime.now().difference(date);

    if (diff.inSeconds < 60) {
      return "Just now";
    } else if (diff.inMinutes < 60) {
      return "${diff.inMinutes} minutes ago";
    } else if (diff.inHours < 24) {
      return "${diff.inHours} hours ago";
    } else if (diff.inDays < 30) {
      return "${diff.inDays} days ago";
    } else if (diff.inDays < 365) {
      return "${(diff.inDays / 30).floor()} months ago";
    } else {
      return "${(diff.inDays / 365).floor()} years ago";
    }
  } //Time ago for created at and updated at timestamps.
}
