import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'home_page_class.dart';


class WomenTopsScreen extends StatefulWidget {
  const WomenTopsScreen({super.key});

  @override
  State<WomenTopsScreen> createState() => _WomenTopsScreenState();
}

class _WomenTopsScreenState extends State<WomenTopsScreen> {
  final List<String> categories = [
    'T-shirts',
    'Crop tops',
    'Sleeveless',
    'Shirts',
    'Blouses',
  ];
  String? selectedCategory;

  final List<Product> products = [
    Product(
      imageUrl: 'https://via.placeholder.com/150/0000FF/FFFFFF?text=Pullover',
      name: 'Pullover',
      brand: 'Mango',
      rating: 4.0,
      reviewCount: 3,
      price: 51.0,
    ),
    Product(
      imageUrl: null, // Set to null to demonstrate "No Image"
      name: 'Blouse',
      brand: 'Dorothy Perkins',
      rating: 0.0,
      reviewCount: 0,
      price: 34.0,
    ),
    Product(
      imageUrl: 'https://via.placeholder.com/150/00FF00/FFFFFF?text=T-shirt',
      name: 'T-shirt',
      brand: 'LOST Ink',
      rating: 4.5,
      reviewCount: 10,
      price: 12.0,
    ),
    Product(
      imageUrl: 'https://via.placeholder.com/150/0000FF/FFFFFF?text=Shirt',
      name: 'Shirt',
      brand: 'Topshop',
      rating: 3.5,
      reviewCount: 3,
      price: 51.0,
    ),
  ];

  @override
  void initState() {
    super.initState();
    selectedCategory = categories[1];
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge, overlays: SystemUiOverlay.values);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // You can also get the context directly if you need to use ScreenUtil.init() inside a specific widget
    // ScreenUtil.init(context, designSize: const Size(375, 812));

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Custom Header using ScreenUtil for padding and sizes
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios, color: Colors.black, size: 24.sp), // Scaled icon size
                    onPressed: () {},
                    visualDensity: VisualDensity.compact,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(Icons.search, color: Colors.black, size: 24.sp), // Scaled icon size
                    onPressed: () {},
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Text(
                'Women\'s tops',
                style: TextStyle(
                  fontSize: 24.sp, // Scaled font size
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(
              height: 40.h, // Scaled height
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected = category == selectedCategory;
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w), // Scaled horizontal padding
                    child: ChoiceChip(
                      label: Text(category, style: TextStyle(fontSize: 14.sp)), // Scaled font size
                      selected: isSelected,
                      selectedColor: Colors.black,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                      onSelected: (selected) {
                        setState(() {
                          selectedCategory = selected ? category : null;
                        });
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.r), // Scaled radius
                        side: BorderSide(
                          color: isSelected ? Colors.black : Colors.grey.shade400,
                        ),
                      ),
                      backgroundColor: Colors.white,
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.w), // Scaled all padding
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.filter_list, size: 20.sp), // Scaled icon size
                      SizedBox(width: 8.w), // Scaled width
                      Text('Filters', style: TextStyle(fontSize: 14.sp)), // Scaled font size
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.arrow_upward, size: 20.sp), // Scaled icon size
                      SizedBox(width: 4.w), // Scaled width
                      Text('Price: lowest to high', style: TextStyle(fontSize: 14.sp)), // Scaled font size
                    ],
                  ),
                  Icon(Icons.grid_view, size: 20.sp), // Scaled icon size
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  final isBlouse = product.name == 'Blouse';

                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w), // Scaled margins
                    decoration: BoxDecoration(
                      color: isBlouse ? Colors.deepPurple.withOpacity(0.1) : Colors.white,
                      borderRadius: BorderRadius.circular(12.r), // Scaled radius
                      border: isBlouse
                          ? Border.all(color: Colors.deepPurple, width: 2.w) // Scaled border width
                          : null,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(8.w), // Scaled padding
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          product.imageUrl != null && product.imageUrl!.isNotEmpty
                              ? ClipRRect(
                            borderRadius: BorderRadius.circular(8.r), // Scaled radius
                            child: Image.network(
                              product.imageUrl!,
                              width: 120.w, // Scaled width
                              height: 120.h, // Scaled height
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 120.w, // Scaled width
                                  height: 120.h, // Scaled height
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200],
                                    borderRadius: BorderRadius.circular(8.r), // Scaled radius
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    'No Image',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(color: Colors.grey, fontSize: 12.sp), // Scaled font size
                                  ),
                                );
                              },
                            ),
                          )
                              : Container(
                            width: 120.w, // Scaled width
                            height: 120.h, // Scaled height
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(8.r), // Scaled radius
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'No Image',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey, fontSize: 12.sp), // Scaled font size
                            ),
                          ),
                          SizedBox(width: 16.w), // Scaled width
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name,
                                  style: TextStyle(
                                    fontSize: 18.sp, // Scaled font size
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  product.brand,
                                  style: TextStyle(
                                    fontSize: 14.sp, // Scaled font size
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(height: 4.h), // Scaled height
                                Row(
                                  children: [
                                    ...List.generate(5, (starIndex) {
                                      return Icon(
                                        starIndex < product.rating
                                            ? Icons.star
                                            : Icons.star_border,
                                        color: Colors.amber,
                                        size: 18.sp, // Scaled icon size
                                      );
                                    }),
                                    Text(
                                      ' (${product.reviewCount})',
                                      style: TextStyle(fontSize: 12.sp, color: Colors.grey), // Scaled font size
                                    ),
                                  ],
                                ),
                                SizedBox(height: 8.h), // Scaled height
                                Text(
                                  '${product.price}\$',
                                  style: TextStyle(
                                    fontSize: 16.sp, // Scaled font size
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Icon(
                              Icons.favorite_border,
                              color: isBlouse ? Colors.deepPurple : Colors.grey,
                              size: 24.sp, // Scaled icon size
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: TextStyle(fontSize: 10.sp), // Scaled font size
        unselectedLabelStyle: TextStyle(fontSize: 10.sp), // Scaled font size
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 24.sp), // Scaled icon size
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart, size: 24.sp), // Scaled icon size
            label: 'Shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag, size: 24.sp), // Scaled icon size
            label: 'Bag',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite, size: 24.sp), // Scaled icon size
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 24.sp), // Scaled icon size
            label: 'Profile',
          ),
        ],
        currentIndex: 1,
        onTap: (index) {
          // Handle navigation
        },
      ),
    );
  }
}