/// مدل یک نوع وسیله نقلیه ترانسفر فرودگاهی
class VehicleModel {
  final String id;
  final String name;       // Economy / Business / Premium Van
  final int maxPassengers;
  final int maxBags;
  final double price;
  final String imageUrl;
  final String description; // برای صفحه Transfer Booking

  const VehicleModel({
    required this.id,
    required this.name,
    required this.maxPassengers,
    required this.maxBags,
    required this.price,
    required this.imageUrl,
    this.description = '',
  });
}

const List<VehicleModel> mockVehicles = [
  VehicleModel(
    id: 'economy',
    name: 'Economy',
    maxPassengers: 4,
    maxBags: 2,
    price: 35,
    imageUrl: 'https://images.unsplash.com/photo-1541899481282-d53bffe3c35d?w=400',
    description: 'Comfortable sedan for up to 4 passengers with 2 medium bags.',
  ),
  VehicleModel(
    id: 'business',
    name: 'Business',
    maxPassengers: 3,
    maxBags: 2,
    price: 55,
    imageUrl: 'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=400',
  ),
  VehicleModel(
    id: 'premium-van',
    name: 'Premium Van',
    maxPassengers: 7,
    maxBags: 4,
    price: 75,
    imageUrl: 'https://images.unsplash.com/photo-1519641471654-76ce0107ad1b?w=400',
  ),
];
