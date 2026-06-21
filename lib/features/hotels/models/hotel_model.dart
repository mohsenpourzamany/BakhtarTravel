/// مدل یک هتل — برای HotelResultsPage و HotelDetailsPage
class HotelModel {
  final String id;
  final String name;
  final double rating;       // تعداد ستاره (مثلاً 5)
  final double score;        // امتیاز عددی (مثلاً 8.7)
  final String scoreLabel;   // Excellent / Wonderful / Very Good
  final int reviewCount;
  final String location;     // Downtown Dubai, Dubai
  final double distanceKm;   // فاصله تا مرکز
  final bool freeCancellation;
  final String imageUrl;
  final String aboutText;
  final List<String> amenities; // Free WiFi, Pool, Spa, ...
  final List<RoomModel> rooms;

  const HotelModel({
    required this.id,
    required this.name,
    required this.rating,
    required this.score,
    required this.scoreLabel,
    required this.reviewCount,
    required this.location,
    required this.distanceKm,
    this.freeCancellation = true,
    required this.imageUrl,
    required this.aboutText,
    required this.amenities,
    required this.rooms,
  });

  /// ارزان‌ترین اتاق — برای نمایش "From $X" در لیست نتایج
  RoomModel get cheapestRoom =>
      rooms.reduce((a, b) => a.price < b.price ? a : b);
}

/// مدل یک نوع اتاق در هتل
class RoomModel {
  final String id;
  final String name;        // Deluxe Room
  final String bedType;      // 2 Twin Beds / 1 King Bed
  final String view;         // City View / Skyline View
  final int sizeSqm;         // 32
  final double price;
  final String currency;
  final bool freeBreakfast;
  final bool freeCancellation;
  final bool payAtProperty;
  final String imageUrl;

  const RoomModel({
    required this.id,
    required this.name,
    required this.bedType,
    required this.view,
    required this.sizeSqm,
    required this.price,
    this.currency = '\$',
    this.freeBreakfast = true,
    this.freeCancellation = true,
    this.payAtProperty = false,
  }) : imageUrl = '';
}

// ── داده نمونه — بعداً با API واقعی (Booking.com) جایگزین می‌شه ──
final HotelModel mockHotel = HotelModel(
  id: 'address-downtown',
  name: 'Address Downtown',
  rating: 5,
  score: 8.7,
  scoreLabel: 'Excellent',
  reviewCount: 1248,
  location: 'Downtown Dubai, Dubai',
  distanceKm: 0.5,
  imageUrl:
      'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=800',
  aboutText:
      'Address Downtown is a 5-star hotel located in the heart of Dubai Downtown, overlooking the Burj Khalifa and Dubai Fountain. It features luxurious rooms, world-class dining, and exceptional service.',
  amenities: const [
    'Free WiFi',
    'Pool',
    'Spa',
    'Fitness Center',
    'Restaurant',
    'Parking',
  ],
  rooms: const [
    RoomModel(
      id: 'deluxe',
      name: 'Deluxe Room',
      bedType: '2 Twin Beds',
      view: 'City View',
      sizeSqm: 32,
      price: 256,
    ),
    RoomModel(
      id: 'deluxe-skyline',
      name: 'Deluxe Skyline Room',
      bedType: '1 King Bed',
      view: 'Skyline View',
      sizeSqm: 35,
      price: 298,
    ),
    RoomModel(
      id: 'premium-suite',
      name: 'Premium Suite',
      bedType: '1 King Bed',
      view: 'City View',
      sizeSqm: 60,
      price: 412,
    ),
  ],
);

// ── لیست هتل‌های نمونه برای صفحه Results ──
final List<HotelModel> mockHotels = [
  mockHotel,
  HotelModel(
    id: 'jumeirah-emirates-towers',
    name: 'Jumeirah Emirates Towers',
    rating: 5,
    score: 9.1,
    scoreLabel: 'Wonderful',
    reviewCount: 980,
    location: 'Sheikh Zayed Road, Dubai',
    distanceKm: 1.2,
    imageUrl:
        'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
    aboutText: 'A landmark 5-star hotel on Sheikh Zayed Road.',
    amenities: const ['Free WiFi', 'Pool', 'Spa', 'Fitness Center'],
    rooms: const [
      RoomModel(
        id: 'deluxe',
        name: 'Deluxe Room',
        bedType: '2 Twin Beds',
        view: 'City View',
        sizeSqm: 30,
        price: 198,
      ),
    ],
  ),
  HotelModel(
    id: 'atlantis-the-palm',
    name: 'Atlantis The Palm',
    rating: 5,
    score: 8.5,
    scoreLabel: 'Very Good',
    reviewCount: 2104,
    location: 'Palm Jumeirah, Dubai',
    distanceKm: 15.6,
    imageUrl:
        'https://images.unsplash.com/photo-1582719508461-905c673771fd?w=800',
    aboutText: 'An iconic resort on Palm Jumeirah with a private beach.',
    amenities: const ['Free WiFi', 'Pool', 'Spa', 'Restaurant', 'Parking'],
    rooms: const [
      RoomModel(
        id: 'deluxe-ocean',
        name: 'Deluxe Ocean View',
        bedType: '1 King Bed',
        view: 'Ocean View',
        sizeSqm: 45,
        price: 312,
      ),
    ],
  ),
];
