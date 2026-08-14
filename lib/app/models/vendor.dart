/// Vendor Model for E-Commerce App
class Vendor {
  final String id;
  final String name;
  final String logo;
  final String address;
  final double distance; // in km
  final double deliveryRadius; // max delivery distance in km
  final double deliveryFee;
  final double rating;
  final int reviewCount;
  final String category;
  final bool isOpen;
  final String estimatedDelivery; // e.g., "25-35 min"

  const Vendor({
    required this.id,
    required this.name,
    required this.logo,
    required this.address,
    required this.distance,
    this.deliveryRadius = 10.0,
    this.deliveryFee = 2.99,
    this.rating = 4.5,
    this.reviewCount = 100,
    this.category = 'Furniture',
    this.isOpen = true,
    this.estimatedDelivery = '2-3 days',
  });

  bool get isInDeliveryZone => distance <= deliveryRadius;
}

/// Sample Vendor Data
class VendorData {
  static List<Vendor> get vendors => const [
    Vendor(
      id: 'v1',
      name: 'Nordic Home',
      logo: 'assets/images/ecommerce/vendor.jpg',
      address: '123 Design Street, Downtown',
      distance: 1.2,
      rating: 4.8,
      reviewCount: 234,
      category: 'Furniture',
      estimatedDelivery: '1-2 days',
    ),
    Vendor(
      id: 'v2',
      name: 'Modern Living',
      logo: 'assets/images/ecommerce/vendor.jpg',
      address: '456 Style Avenue, Midtown',
      distance: 2.5,
      rating: 4.6,
      reviewCount: 178,
      category: 'Furniture',
      estimatedDelivery: '2-3 days',
    ),
    Vendor(
      id: 'v3',
      name: 'Comfort Zone',
      logo: 'assets/images/ecommerce/vendor.jpg',
      address: '789 Cozy Lane, Uptown',
      distance: 3.8,
      rating: 4.4,
      reviewCount: 95,
      category: 'Home Decor',
      estimatedDelivery: '2-4 days',
    ),
    Vendor(
      id: 'v4',
      name: 'Urban Decor',
      logo: 'assets/images/ecommerce/vendor.jpg',
      address: '321 Trendy Blvd, Arts District',
      distance: 5.2,
      rating: 4.7,
      reviewCount: 312,
      category: 'Furniture',
      estimatedDelivery: '3-5 days',
    ),
  ];
}
