/// مدل یک تور — برای ToursListPage, TourDetailsPage و TourBookingPage
class TourModel {
  final String id;
  final String title;          // Best of Turkey
  final String badge;          // Best Seller / Popular / Best Value / Featured Tour
  final String country;        // Turkey
  final List<String> cities;   // Istanbul, Cappadocia, Pamukkale
  final int days;
  final int nights;
  final String tourType;       // Group Tour
  final double rating;
  final int reviewCount;
  final double pricePerPerson;
  final double childPrice;
  final String imageUrl;
  final String hotelStars;     // 4 Star
  final bool mealsIncluded;
  final String transport;      // AC Bus
  final String guideLanguage;  // English
  final String aboutText;
  final List<String> highlights;
  final List<TourItineraryDay> itinerary;

  const TourModel({
    required this.id,
    required this.title,
    this.badge = 'Best Seller',
    this.country = '',
    required this.cities,
    required this.days,
    required this.nights,
    this.tourType = 'Group Tour',
    required this.rating,
    required this.reviewCount,
    required this.pricePerPerson,
    required this.childPrice,
    required this.imageUrl,
    this.hotelStars = '4 Star',
    this.mealsIncluded = true,
    this.transport = 'AC Bus',
    this.guideLanguage = 'English',
    this.aboutText = '',
    this.highlights = const [],
    this.itinerary = const [],
  });
}

class TourItineraryDay {
  final int day;
  final String title;
  final String description;
  const TourItineraryDay({required this.day, required this.title, required this.description});
}

// ── داده نمونه — بعداً با API واقعی جایگزین می‌شه ──
final TourModel mockTour = TourModel(
  id: 'best-of-turkey',
  title: 'Best of Turkey',
  cities: const ['Istanbul', 'Cappadocia', 'Pamukkale'],
  days: 7,
  nights: 6,
  rating: 4.8,
  reviewCount: 128,
  pricePerPerson: 899,
  childPrice: 699,
  imageUrl: 'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?w=800',
  aboutText:
      'Explore the wonders of Turkey on this 7-day journey through Istanbul, Cappadocia, and Pamukkale. Discover historic sites, breathtaking landscapes, and immerse yourself in the rich culture and cuisine.',
  highlights: const [
    'Visit Hagia Sophia and Blue Mosque in Istanbul',
    'Explore the unique landscapes of Cappadocia',
    'Experience the hot air balloon ride (optional)',
    'Discover the natural terraces of Pamukkale',
    'Enjoy local Turkish cuisine and culture',
  ],
  itinerary: const [
    TourItineraryDay(
      day: 1,
      title: 'Arrival in Istanbul',
      description: 'Arrive in Istanbul and transfer to hotel. Evening at leisure.',
    ),
    TourItineraryDay(
      day: 2,
      title: 'Istanbul City Tour',
      description: 'Visit Hagia Sophia, Blue Mosque, Topkapi Palace and Grand Bazaar.',
    ),
  ],
);

final List<TourModel> mockTours = [
  TourModel(
    id: 'dubai-luxury-experience',
    title: 'Dubai Luxury Experience',
    badge: 'Featured Tour',
    country: 'United Arab Emirates',
    cities: const ['Dubai'],
    days: 5,
    nights: 4,
    rating: 4.9,
    reviewCount: 320,
    pricePerPerson: 899,
    childPrice: 699,
    imageUrl: 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=800',
    aboutText:
        'Experience the best of Dubai — from iconic skyscrapers to golden deserts — on this 5-day luxury journey.',
    highlights: const [
      'Visit Burj Khalifa observation deck',
      'Desert safari with BBQ dinner',
      'Dubai Mall and Dubai Fountain show',
      'Palm Jumeirah sightseeing',
    ],
    itinerary: const [
      TourItineraryDay(day: 1, title: 'Arrival in Dubai', description: 'Arrive in Dubai and transfer to hotel.'),
      TourItineraryDay(day: 2, title: 'City Tour', description: 'Visit Burj Khalifa, Dubai Mall and Dubai Fountain.'),
    ],
  ),
  mockTour, // Best of Turkey — همون تور قبلی، استفاده‌شده در TourDetails
  TourModel(
    id: 'istanbul-discovery',
    title: 'Istanbul Discovery',
    badge: 'Best Seller',
    country: 'Turkey',
    cities: const ['Istanbul'],
    days: 4,
    nights: 3,
    rating: 4.8,
    reviewCount: 210,
    pricePerPerson: 420,
    childPrice: 320,
    imageUrl: 'https://images.unsplash.com/photo-1541432901042-2d8bd64b4a9b?w=800',
    aboutText:
        'Discover the magic of Istanbul where East meets West, with visits to historic mosques and bazaars.',
    highlights: const [
      'Hagia Sophia and Blue Mosque',
      'Grand Bazaar shopping',
      'Bosphorus cruise',
    ],
    itinerary: const [
      TourItineraryDay(day: 1, title: 'Arrival in Istanbul', description: 'Arrive and check in to hotel.'),
      TourItineraryDay(day: 2, title: 'Old City Tour', description: 'Visit Hagia Sophia, Blue Mosque, Topkapi Palace.'),
    ],
  ),
  const TourModel(
    id: 'maldives-paradise',
    title: 'Maldives Paradise',
    badge: 'Popular',
    country: 'Maldives',
    cities: ['Male'],
    days: 5,
    nights: 4,
    rating: 4.9,
    reviewCount: 180,
    pricePerPerson: 1250,
    childPrice: 950,
    imageUrl: 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?w=800',
    aboutText:
        'Escape to a tropical paradise with overwater villas, crystal-clear lagoons, and white sandy beaches.',
    highlights: [
      'Overwater villa stay',
      'Snorkeling and diving excursions',
      'Sunset dolphin cruise',
    ],
    itinerary: [
      TourItineraryDay(day: 1, title: 'Arrival in Male', description: 'Speedboat transfer to resort island.'),
      TourItineraryDay(day: 2, title: 'Island Leisure', description: 'Free day for water sports and relaxation.'),
    ],
  ),
  const TourModel(
    id: 'cappadocia-adventure',
    title: 'Cappadocia Adventure',
    badge: 'Best Value',
    country: 'Turkey',
    cities: ['Cappadocia'],
    days: 3,
    nights: 2,
    rating: 4.7,
    reviewCount: 150,
    pricePerPerson: 320,
    childPrice: 250,
    imageUrl: 'https://images.unsplash.com/photo-1641128324972-af3212f0f6bd?w=800',
    aboutText:
        'Marvel at the surreal landscapes of Cappadocia, famous for its fairy chimneys and hot air balloons.',
    highlights: [
      'Hot air balloon ride at sunrise (optional)',
      'Goreme Open Air Museum',
      'Underground city exploration',
    ],
    itinerary: [
      TourItineraryDay(day: 1, title: 'Arrival in Cappadocia', description: 'Transfer to cave hotel.'),
      TourItineraryDay(day: 2, title: 'Valleys & Museum', description: 'Visit Goreme Open Air Museum and valleys.'),
    ],
  ),
];
