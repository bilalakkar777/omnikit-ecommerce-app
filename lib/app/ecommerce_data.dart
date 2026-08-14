import 'package:flutter/material.dart';

/// Product Variant (size, color options)
class ProductVariant {
  final String name; // e.g., "Size", "Color"
  final List<String> options;
  final String? selectedOption;

  const ProductVariant({
    required this.name,
    required this.options,
    this.selectedOption,
  });
}

/// Product Add-on (extra options)
class ProductAddOn {
  final String id;
  final String name;
  final double price;
  bool isSelected;

  ProductAddOn({
    required this.id,
    required this.name,
    required this.price,
    this.isSelected = false,
  });
}

/// E-Commerce Product Model (Enhanced)
class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String category;
  final String description;
  final List<int> colors; // Color hex values
  final bool isFavorite;
  final String vendorId;
  final int cartInterest; // Number of people who added to cart in last 24h
  final List<String> sizes;
  final List<String> colorNames;
  final List<ProductAddOn>? addOns;
  final bool allowFileUpload; // For prescriptions, custom designs

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.description = '',
    this.colors = const [],
    this.isFavorite = false,
    this.vendorId = 'v1',
    this.cartInterest = 0,
    this.sizes = const [],
    this.colorNames = const [],
    this.addOns,
    this.allowFileUpload = false,
  });

  Product copyWith({bool? isFavorite, String? vendorId, int? cartInterest}) {
    return Product(
      id: id,
      name: name,
      price: price,
      imageUrl: imageUrl,
      category: category,
      description: description,
      colors: colors,
      isFavorite: isFavorite ?? this.isFavorite,
      vendorId: vendorId ?? this.vendorId,
      cartInterest: cartInterest ?? this.cartInterest,
      sizes: sizes,
      colorNames: colorNames,
      addOns: addOns,
      allowFileUpload: allowFileUpload,
    );
  }
}

/// E-Commerce Category Model
class Category {
  final String id;
  final String name;
  final IconData icon;

  const Category({required this.id, required this.name, required this.icon});
}

/// Search History
class SearchHistory {
  static List<String> recentSearches = [
    'Nordic chair',
    'Velvet sofa',
    'Office desk',
  ];

  static List<String> trendingSearches = [
    'Ergonomic chair',
    'Standing desk',
    'Memory foam',
    'LED lamp',
    'Bookshelf',
  ];
}

/// Dummy Data for E-Commerce
class EcommerceData {
  static const List<String> roomTabs = [
    'Kitchen',
    'Bedroom',
    'Hallway',
    'Living',
    'Office',
  ];

  static List<Category> get categories => const [
    Category(id: '1', name: 'Chairs', icon: Icons.chair_outlined),
    Category(id: '2', name: 'Beds', icon: Icons.bed_outlined),
    Category(id: '3', name: 'Tables', icon: Icons.table_bar_outlined),
    Category(id: '4', name: 'Sofas', icon: Icons.weekend_outlined),
  ];

  static List<Product> get products => [
    Product(
      id: '1',
      name: 'Nordic Armchair',
      price: 25,
      imageUrl: 'assets/images/ecommerce/chair01.jpg',
      category: 'Chairs',
      description:
          'A stunning Nordic-inspired armchair featuring clean lines and a timeless design. Crafted with premium solid wood frame and soft cushioned seat, this chair brings Scandinavian elegance to any living space. Perfect for reading corners or as an accent piece.',
      colors: [0xFF4A6572, 0xFFE8B4B8, 0xFFE8DCD0],
      vendorId: 'v1',
      cartInterest: 15,
      sizes: ['Small', 'Medium', 'Large'],
      colorNames: ['Slate Blue', 'Blush Pink', 'Cream'],
      addOns: [
        ProductAddOn(id: 'a1', name: 'Cushion Cover', price: 5.99),
        ProductAddOn(id: 'a2', name: 'Arm Rest Covers', price: 3.99),
        ProductAddOn(id: 'a3', name: 'Assembly Service', price: 15.00),
      ],
    ),
    Product(
      id: '2',
      name: 'Pink Velvet Chair',
      price: 30,
      imageUrl: 'assets/images/ecommerce/chair02.jpeg',
      category: 'Chairs',
      description:
          'Make a bold statement with this luxurious pink velvet chair. The plush velvet upholstery offers supreme comfort while the golden-toned wooden legs add a touch of mid-century modern charm. Ideal for bedrooms, vanities, or chic living rooms.',
      colors: [0xFF4A6572, 0xFFE8B4B8, 0xFFE8DCD0],
      vendorId: 'v1',
      cartInterest: 8,
      sizes: ['Standard'],
      colorNames: ['Slate Blue', 'Blush Pink', 'Cream'],
      addOns: [
        ProductAddOn(id: 'a1', name: 'Velvet Protector Spray', price: 9.99),
        ProductAddOn(id: 'a3', name: 'Assembly Service', price: 15.00),
      ],
    ),
    Product(
      id: '3',
      name: 'Cream Lounge Chair',
      price: 25,
      imageUrl: 'assets/images/ecommerce/chair03.jpeg',
      category: 'Chairs',
      description:
          'Sink into relaxation with this cream lounge chair. Featuring ergonomic design with a gently curved backrest and wide seat cushion, it provides exceptional comfort for extended lounging. The neutral cream fabric complements any interior style.',
      colors: [0xFF4A6572, 0xFFE8B4B8, 0xFFE8DCD0],
      vendorId: 'v2',
      cartInterest: 23,
      sizes: ['Regular', 'Wide'],
      colorNames: ['Slate Blue', 'Blush Pink', 'Cream'],
      addOns: [
        ProductAddOn(id: 'a1', name: 'Ottoman', price: 49.99),
        ProductAddOn(id: 'a2', name: 'Throw Pillow Set', price: 19.99),
        ProductAddOn(id: 'a3', name: 'Assembly Service', price: 15.00),
      ],
    ),
    Product(
      id: '4',
      name: 'Grey Accent Chair',
      price: 25,
      imageUrl: 'assets/images/ecommerce/chair04.jpg',
      category: 'Chairs',
      description:
          'Contemporary sophistication meets comfort in this grey accent chair. The sleek fabric upholstery and tapered wooden legs create a modern aesthetic, while the deep seat and supportive back ensure all-day comfort. A versatile addition to any room.',
      colors: [0xFF4A6572, 0xFFE8B4B8, 0xFFE8DCD0],
      vendorId: 'v2',
      cartInterest: 12,
      sizes: ['Standard', 'Compact'],
      colorNames: ['Slate Blue', 'Blush Pink', 'Cream'],
    ),
    Product(
      id: '5',
      name: 'Leather Executive',
      price: 30,
      imageUrl: 'assets/images/ecommerce/chair05.png',
      category: 'Chairs',
      description:
          'Command your workspace with this premium brown leather executive chair. Featuring genuine leather upholstery, adjustable height, and ergonomic lumbar support, it combines professional elegance with all-day comfort. Perfect for home offices and executive suites.',
      colors: [0xFF4A6572, 0xFFE8B4B8, 0xFFE8DCD0],
      vendorId: 'v3',
      cartInterest: 31,
      sizes: ['Standard'],
      colorNames: ['Brown', 'Black', 'Tan'],
      addOns: [
        ProductAddOn(id: 'a1', name: 'Leather Care Kit', price: 14.99),
        ProductAddOn(id: 'a2', name: 'Extended Warranty', price: 29.99),
        ProductAddOn(id: 'a3', name: 'Assembly Service', price: 15.00),
      ],
      allowFileUpload: true, // Custom embroidery instructions
    ),
    Product(
      id: '6',
      name: 'Teal Designer Chair',
      price: 35,
      imageUrl: 'assets/images/ecommerce/chair01.jpg',
      category: 'Chairs',
      description:
          'A bold teal designer chair that serves as both functional seating and an artistic statement piece. The vibrant color paired with sculptural form makes this chair a conversation starter. Ideal for modern homes seeking a pop of color and personality.',
      colors: [0xFF4A6572, 0xFFE8B4B8, 0xFFE8DCD0],
      vendorId: 'v4',
      cartInterest: 5,
      sizes: ['One Size'],
      colorNames: ['Teal', 'Coral', 'Mustard'],
    ),
  ];
}
