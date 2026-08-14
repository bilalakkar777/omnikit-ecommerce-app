import '../ecommerce_data.dart';

/// Order Status enum
enum OrderStatus {
  placed,
  preparing,
  pickedUp,
  outForDelivery,
  delivered,
  cancelled,
}

/// Order Model for E-Commerce App
class Order {
  final String id;
  final String orderNumber;
  final List<OrderItem> items;
  final String vendorId;
  final String vendorName;
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime? estimatedDelivery;
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final String deliveryAddress;
  final String? driverNotes;
  final Driver? driver;
  final double? driverLatitude;
  final double? driverLongitude;

  const Order({
    required this.id,
    required this.orderNumber,
    required this.items,
    required this.vendorId,
    required this.vendorName,
    required this.status,
    required this.createdAt,
    this.estimatedDelivery,
    required this.subtotal,
    this.deliveryFee = 2.99,
    this.tax = 0.0,
    required this.deliveryAddress,
    this.driverNotes,
    this.driver,
    this.driverLatitude,
    this.driverLongitude,
  });

  double get total => subtotal + deliveryFee + tax;

  String get statusText {
    switch (status) {
      case OrderStatus.placed:
        return 'Order Placed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.pickedUp:
        return 'Picked Up';
      case OrderStatus.outForDelivery:
        return 'Out for Delivery';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  int get statusStep {
    switch (status) {
      case OrderStatus.placed:
        return 0;
      case OrderStatus.preparing:
        return 1;
      case OrderStatus.pickedUp:
        return 2;
      case OrderStatus.outForDelivery:
        return 3;
      case OrderStatus.delivered:
        return 4;
      case OrderStatus.cancelled:
        return -1;
    }
  }
}

/// Order Item - product with quantity
class OrderItem {
  final Product product;
  final int quantity;
  final String? selectedSize;
  final String? selectedColor;
  final List<String> addOns;

  const OrderItem({
    required this.product,
    required this.quantity,
    this.selectedSize,
    this.selectedColor,
    this.addOns = const [],
  });

  double get itemTotal => product.price * quantity;
}

/// Driver Model
class Driver {
  final String id;
  final String name;
  final String phone;
  final String photo;
  final double rating;
  final String vehicleInfo;

  const Driver({
    required this.id,
    required this.name,
    required this.phone,
    required this.photo,
    this.rating = 4.8,
    this.vehicleInfo = 'White Van',
  });
}

/// Sample Order Data
class OrderData {
  static List<Order> get orders => [
    Order(
      id: 'ord1',
      orderNumber: 'ORD-2024-001',
      items: [
        OrderItem(
          product: EcommerceData.products[0],
          quantity: 1,
          selectedColor: 'Blue',
        ),
        OrderItem(product: EcommerceData.products[2], quantity: 2),
      ],
      vendorId: 'v1',
      vendorName: 'Nordic Home',
      status: OrderStatus.outForDelivery,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      estimatedDelivery: DateTime.now().add(const Duration(minutes: 30)),
      subtotal: 75.00,
      deliveryAddress: '123 Main Street, San Francisco, CA 94102',
      driverNotes: 'Gate code 1234, leave at door',
      driver: const Driver(
        id: 'd1',
        name: 'John Smith',
        phone: '+1 555-0123',
        photo: 'assets/images/ecommerce/driver.jpg',
        rating: 4.9,
        vehicleInfo: 'White Transit Van - ABC 1234',
      ),
      driverLatitude: 37.7849,
      driverLongitude: -122.4094,
    ),
    Order(
      id: 'ord2',
      orderNumber: 'ORD-2024-002',
      items: [OrderItem(product: EcommerceData.products[1], quantity: 1)],
      vendorId: 'v2',
      vendorName: 'Modern Living',
      status: OrderStatus.delivered,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      subtotal: 30.00,
      deliveryAddress: '456 Business Ave, San Francisco, CA 94103',
    ),
  ];
}
