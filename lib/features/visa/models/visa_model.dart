/// مدل یک کشور/نوع ویزا — برای VisaServicesPage و VisaApplicationPage
class VisaModel {
  final String id;
  final String country;        // United Arab Emirates
  final String visaType;       // Tourist Visa
  final int stayDays;          // 30
  final String entryType;      // Single Entry / Multiple Entry
  final double price;
  final String processingTime; // 3 - 5 Working Days
  final String imageUrl;
  final bool highSuccessRate;

  const VisaModel({
    required this.id,
    required this.country,
    required this.visaType,
    required this.stayDays,
    required this.entryType,
    required this.price,
    required this.processingTime,
    required this.imageUrl,
    this.highSuccessRate = true,
  });
}

// ── داده نمونه — بعداً با سرویس واقعی ویزا جایگزین می‌شه ──
final List<VisaModel> mockVisas = [
  const VisaModel(
    id: 'uae',
    country: 'United Arab Emirates',
    visaType: 'Tourist Visa',
    stayDays: 30,
    entryType: 'Single Entry',
    price: 120,
    processingTime: '3 - 5 Working Days',
    imageUrl: 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=400',
  ),
  const VisaModel(
    id: 'turkey',
    country: 'Turkey',
    visaType: 'Tourist Visa',
    stayDays: 30,
    entryType: 'Single Entry',
    price: 90,
    processingTime: '4 - 6 Working Days',
    imageUrl: 'https://images.unsplash.com/photo-1541432901042-2d8bd64b4a9b?w=400',
  ),
  const VisaModel(
    id: 'schengen',
    country: 'Schengen Visa',
    visaType: 'Tourist Visa',
    stayDays: 90,
    entryType: 'Multiple Entry',
    price: 180,
    processingTime: '7 - 10 Working Days',
    imageUrl: 'https://images.unsplash.com/photo-1473959383410-995cc1cd0e7e?w=400',
  ),
  const VisaModel(
    id: 'uk',
    country: 'United Kingdom',
    visaType: 'Tourist Visa',
    stayDays: 180, // 6 Months
    entryType: 'Multiple Entry',
    price: 150,
    processingTime: '6 - 8 Working Days',
    imageUrl: 'https://images.unsplash.com/photo-1486299267070-83823f5448dd?w=400',
  ),
];
