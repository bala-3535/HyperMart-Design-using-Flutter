import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final double price;
  final double rating;
  final String imageUrl;
  final String offerText;
  final bool isFavorite;
  final bool cartIsEmpty;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.offerText,
    required this.isFavorite,
    required this.cartIsEmpty,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              // Product Image
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                child: Image.network(
                  imageUrl,
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              // Favorite icon
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  width: 30,
                  height: 30,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    shape: BoxShape.circle,
                  ),
                  child: isFavorite
                      ? Icon(Icons.favorite, color: Colors.red, size: 18)
                      : Icon(Icons.favorite_border, size: 18),
                ),
              ),

              // Diagonal Ribbon
              Positioned(
                top: 12,
                right: -28,
                child: Transform.rotate(
                  angle: 0.785398, // 45 degrees
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 30,
                    ),
                    color: Colors.red,
                    child: Text(
                      offerText,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Product Name
          Text(name, style: const TextStyle(fontWeight: FontWeight.w500)),

          const SizedBox(height: 6),

          // Price & Rating
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "\u20B9 $price",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 10),
              Text(
                rating.toString(),
                style: const TextStyle(color: Colors.orange),
              ),
              const Icon(Icons.star, color: Colors.amber, size: 16),
            ],
          ),

          const SizedBox(height: 8),

          // Quantity Control
          cartIsEmpty
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 32,
                      width: 140,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.orange.shade400),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          "Add To Cart",
                          style: TextStyle(color: Colors.orange.shade400),
                        ),
                      ),
                    ),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color: Colors.red.shade400,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.remove,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "2",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}
