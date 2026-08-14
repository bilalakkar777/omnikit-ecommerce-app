/// Address Model for E-Commerce App
class Address {
  final String id;
  final String label; // e.g., "Home", "Work", "Gym"
  final String street;
  final String city;
  final String state;
  final String zipCode;
  final String country;
  final double latitude;
  final double longitude;
  final bool isDefault;
  final String? apartmentNumber;
  final String? gateCode;

  const Address({
    required this.id,
    required this.label,
    required this.street,
    required this.city,
    this.state = '',
    this.zipCode = '',
    this.country = 'USA',
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.isDefault = false,
    this.apartmentNumber,
    this.gateCode,
  });

  String get fullAddress =>
      '$street, $city${state.isNotEmpty ? ', $state' : ''} $zipCode';

  Address copyWith({
    String? id,
    String? label,
    String? street,
    String? city,
    String? state,
    String? zipCode,
    String? country,
    double? latitude,
    double? longitude,
    bool? isDefault,
    String? apartmentNumber,
    String? gateCode,
  }) {
    return Address(
      id: id ?? this.id,
      label: label ?? this.label,
      street: street ?? this.street,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      country: country ?? this.country,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isDefault: isDefault ?? this.isDefault,
      apartmentNumber: apartmentNumber ?? this.apartmentNumber,
      gateCode: gateCode ?? this.gateCode,
    );
  }
}

/// Sample Address Data
class AddressData {
  static List<Address> savedAddresses = [
    const Address(
      id: 'addr1',
      label: 'Home',
      street: '123 Main Street',
      city: 'San Francisco',
      state: 'CA',
      zipCode: '94102',
      isDefault: true,
    ),
    const Address(
      id: 'addr2',
      label: 'Work',
      street: '456 Business Ave, Suite 200',
      city: 'San Francisco',
      state: 'CA',
      zipCode: '94103',
    ),
    const Address(
      id: 'addr3',
      label: 'Gym',
      street: '789 Fitness Blvd',
      city: 'San Francisco',
      state: 'CA',
      zipCode: '94104',
    ),
  ];

  static Address? get defaultAddress =>
      savedAddresses.where((a) => a.isDefault).firstOrNull;
}
