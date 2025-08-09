import 'package:flutter/material.dart';
import 'package:sincere_agro_tasks/widgets/ads_banner.dart';
import 'package:sincere_agro_tasks/widgets/categories_card.dart';
import 'package:sincere_agro_tasks/widgets/deals_card.dart';
import 'package:sincere_agro_tasks/widgets/order_data_view.dart';
import 'package:sincere_agro_tasks/widgets/product_card.dart';
import 'package:sincere_agro_tasks/widgets/title_bar.dart';
import 'package:sincere_agro_tasks/widgets/top_brand_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedLang = "Eng"; // default language

  final List<String> languages = ["Eng", "Hindi"];

  final List<dynamic> categoriesList = [
    {"icon": Icons.shop, "title": "Shop", "color": Colors.teal.shade400},
    {"icon": Icons.ac_unit_sharp, "title": "Fruits", "color": Colors.blue},
    {
      "icon": Icons.accessibility_sharp,
      "title": "Vegetables",
      "color": Colors.orange,
    },
    {"icon": Icons.grain, "title": "Grains", "color": Colors.green},
    {"icon": Icons.local_bar, "title": "Beverages", "color": Colors.purple},
  ];
  final List<dynamic> dealsList = [
    {
      "image":
          "https://cdn.shopify.com/s/files/1/0657/8569/2375/files/blanka-logo-type-example-1.jpg",
    },
    {
      "image":
          "https://media.designrush.com/tinymce_images/73336/conversions/nars-logo-content.jpg",
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNAdzixNq9RJqohkWpLEVsdrLJIAe7vFb5XHXXPp7lyZ8ahhreRo5mT7zFatFtiGbJMRU&usqp=CAU",
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSthPN8R9nX_0y4SZR9xDX8_cXkIt-YwaK1XEN_oh57-v23Ul5TZJf6braMLgSFeLqwtGw&usqp=CAU",
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTGNNHs324wO9koDwdnwPLHQI90XaugZf-9GE8tgZCXLNIpI5vknFs4a49lcVjK8mj0c4o&usqp=CAU",
    },
  ];

  final List<dynamic> topBrandList = [
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3tk4S-yxQozfpPEUsVpIgDJqVQiZVEZ8oqA&s",
    },
    {
      "image":
          "https://img.freepik.com/premium-vector/food-drink-company-logo-template_1286368-96890.jpg",
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4r2jvDhaqZbiRQvBhfpTKsgjDNY798e9jxzFK5ke-uiChRYSqZLweVQHEQFRgN41tvSo&usqp=CAU",
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxV0Qo6_Qgun50YbMVH8qOEEdqm7smT2XcmJFooZ2P8hC-EbHXwAAf3XSHdXv7eAd12vs&usqp=CAU",
    },
    {
      "image":
          "https://growstar.in/wp-content/uploads/2022/04/71pAnv1D91L._SL1500_-min.jpg",
    },
  ];

  final List<dynamic> productsList = [
    {
      "image":
          "https://growstar.in/wp-content/uploads/2022/04/71pAnv1D91L._SL1500_-min.jpg",

      "price": 100.0,
      "isFavorite": true,
      "name": "Product 1",
      "rating": 4.5,
      "offerText": "10% Off",
      "cartIsEmpty": false,
    },
    {
      "image":
          "https://m.media-amazon.com/images/I/31zbt+bMtaL._SY300_SX300_.jpg",

      "price": 300.0,
      "isFavorite": true,
      "name": "Product 2",
      "rating": 2.5,
      "offerText": "50% Off",
      "cartIsEmpty": true,
    },
    {
      "image":
          "https://m.media-amazon.com/images/I/41UXk5+BYrL._PIbundle-12,TopRight,0,0_AA500SH20_.jpg",

      "price": 1020.0,
      "isFavorite": true,
      "name": "Product 4",
      "rating": 3.5,
      "offerText": "60% Off",
      "cartIsEmpty": true,
    },
    {
      "image":
          "https://m.media-amazon.com/images/I/41Of7BEiAUL._SX300_SY300_QL70_FMwebp_.jpg",

      "price": 500.0,
      "isFavorite": true,
      "name": "Product 5",
      "rating": 2.5,
      "offerText": "10% Off",
      "cartIsEmpty": false,
    },
    {
      "image":
          "https://m.media-amazon.com/images/I/41QH-NXdihL._SX300_SY300_QL70_FMwebp_.jpg",

      "price": 1000.0,
      "isFavorite": true,
      "name": "Product 6",
      "rating": 1.5,
      "offerText": "20% Off",
      "cartIsEmpty": false,
    },
    {
      "image":
          "https://m.media-amazon.com/images/I/51M7klmjgvL._SX300_SY300_QL70_FMwebp_.jpg",

      "price": 100.0,
      "isFavorite": true,
      "name": "Product 7",
      "rating": 4.9,
      "offerText": "20% Off",
      "cartIsEmpty": false,
    },
  ];

  final List<dynamic> adsList = [
    {
      "image":
          "https://www.wordstream.com/wp-content/uploads/2021/07/persuasive-ads-coca-cola-1.jpg",
    },
    {
      "image":
          "https://d1csarkz8obe9u.cloudfront.net/posterpreviews/modern-grocery-store-instagram-post-design-template-2f1ff36bec2b7fa2fb3c5c6c47872f9e_screen.jpg?ts=1718634717",
    },
    {
      "image":
          "https://img.freepik.com/free-vector/flat-design-grocery-store-sale-banner_23-2151074240.jpg?semt=ais_hybrid&w=740&q=80",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(22.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        "Hyper",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Colors.orange,
                        ),
                      ),
                      Text(
                        "Mart",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Colors.teal.shade400,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 80,
                        child: DropdownButton<String>(
                          dropdownColor: Colors.white,
                          focusColor: Colors.white,
                          value: selectedLang,
                          icon: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Colors.grey[400],
                          ),
                          underline: const SizedBox(),
                          style: TextStyle(fontSize: 16, color: Colors.black),
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedLang = newValue!;
                            });
                          },
                          items: languages.map((String lang) {
                            return DropdownMenuItem<String>(
                              value: lang,
                              child: Text(lang),
                            );
                          }).toList(),
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Icon(
                          Icons.notifications,
                          color: Colors.deepOrangeAccent.shade200,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.teal.shade400,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: const Icon(
                      Icons.location_on_outlined,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Delhi, India"),
                        Text("BTM Layout, 500628"),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                ],
              ),
              SizedBox(height: 20),
              SearchBar(
                leading: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: const Icon(Icons.search, color: Colors.grey),
                ),
                hintText: "Search Anything...",
                textStyle: WidgetStateProperty.all(
                  TextStyle(color: Colors.grey),
                ),
                backgroundColor: WidgetStateProperty.all(Colors.grey.shade200),
                elevation: WidgetStateProperty.all(0),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                trailing: [
                  Container(width: 2, height: 22, color: Colors.grey.shade300),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.mic_none,
                      size: 26,
                      color: Colors.teal.shade400,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(
                height: 180,
                width: double.infinity,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: adsList.length,
                  itemBuilder: (context, index) {
                    return AdsBanner(image: adsList[index]["image"]);
                  },
                ),
              ),
              SizedBox(height: 20),
              titleBar(title: "Categories"),
              SizedBox(height: 20),
              Container(
                height: 120,
                width: double.infinity,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categoriesList.length,
                  itemBuilder: (context, index) {
                    return CategoriesCard(
                      icon: categoriesList[index]["icon"],
                      title: categoriesList[index]["title"],
                      color: categoriesList[index]["color"],
                    );
                  },
                ),
              ),
              SizedBox(height: 20),

              titleBar(title: "Previous Order"),
              SizedBox(height: 20),

              OrderDataView(
                date: "9 Aug 2025",
                image_1:
                    "https://m.media-amazon.com/images/I/81cwNNnK8SL._SL1500_.jpg",
                image_2:
                    "https://growstar.in/wp-content/uploads/2021/07/51kQMEbZxL._SL1000_-min-1.jpg",
                image_3:
                    "https://growstar.in/wp-content/uploads/2022/04/71pAnv1D91L._SL1500_-min.jpg",
                amount: "1000",
                id: "#123456789",
                offer: "10% OFF",
              ),
              SizedBox(height: 20),
              titleBar(title: "Popular Deals"),

              SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.66,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(
                    name: productsList[index]["name"],
                    price: productsList[index]["price"] as double,
                    rating: productsList[index]["rating"] as double,
                    imageUrl: productsList[index]["image"],
                    offerText: productsList[index]["offerText"],
                    cartIsEmpty: productsList[index]["cartIsEmpty"],
                    isFavorite: productsList[index]["isFavorite"],
                  );
                },
                itemCount: productsList.length,
              ),
              SizedBox(height: 20),
              titleBar(title: "Top Brands"),
              SizedBox(height: 20),

              Container(
                height: 90,
                width: double.infinity,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: topBrandList.length,
                  itemBuilder: (context, index) {
                    return TopBrandList(imageUrl: topBrandList[index]["image"]);
                  },
                ),
              ),
              SizedBox(height: 20),
              titleBar(title: "Exclusive Beauty Deals"),
              SizedBox(height: 20),
              GridView.builder(
                itemCount: dealsList.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),

                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.3,
                ),
                itemBuilder: (context, index) {
                  return DealsCard(imageUrl: dealsList[index]["image"]);
                },
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
