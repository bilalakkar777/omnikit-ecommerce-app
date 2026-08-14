import '../models/vendor.dart';

/// Location Service for distance calculations and zone detection
class LocationService {
  // Mock user location (San Francisco downtown)
  static const double userLatitude = 37.7749;
  static const double userLongitude = -122.4194;

  /// Get all vendors sorted by distance
  static List<Vendor> getVendorsByDistance() {
    final vendors = List<Vendor>.from(VendorData.vendors);
    vendors.sort((a, b) => a.distance.compareTo(b.distance));
    return vendors;
  }

  /// Get vendors within delivery zone
  static List<Vendor> getVendorsInDeliveryZone() {
    return VendorData.vendors.where((v) => v.isInDeliveryZone).toList();
  }

  /// Get nearby vendors (within 5km)
  static List<Vendor> getNearbyVendors({double maxDistance = 5.0}) {
    return VendorData.vendors.where((v) => v.distance <= maxDistance).toList()
      ..sort((a, b) => a.distance.compareTo(b.distance));
  }

  /// Format distance string
  static String formatDistance(double distance) {
    if (distance < 1) {
      return '${(distance * 1000).toInt()} m';
    }
    return '${distance.toStringAsFixed(1)} km';
  }

  /// Calculate estimated delivery time based on distance
  static String getEstimatedDelivery(double distance) {
    if (distance < 2) {
      return '1-2 days';
    } else if (distance < 5) {
      return '2-3 days';
    } else {
      return '3-5 days';
    }
  }
}
