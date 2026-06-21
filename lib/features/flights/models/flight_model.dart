/// مدل یک پرواز — برای استفاده در FlightResultsPage و FlightDetailsPage
class FlightModel {
  final String id;
  final String airlineName;
  final String airlineCode;     // مثل FZ, EK, G9
  final String flightNumber;    // مثل FZ 505
  final String airlineLogoAsset; // مسیر لوگوی ایرلاین

  final String fromCode;        // KBL
  final String fromCity;        // Kabul
  final String fromAirport;     // Hamid Karzai International Airport
  final String toCode;          // DXB
  final String toCity;          // Dubai
  final String toAirport;       // Dubai International Airport

  final String departTime;      // 08:30
  final String arriveTime;      // 11:00
  final String duration;        // 2h 30m
  final bool isDirect;          // مستقیم یا با توقف

  final double price;
  final String currency;        // $
  final String aircraft;        // Boeing 737-800
  final String travelClass;     // Economy
  final int baggageKg;          // 20

  final bool isBest;            // برچسب "Best"

  const FlightModel({
    required this.id,
    required this.airlineName,
    required this.airlineCode,
    required this.flightNumber,
    required this.airlineLogoAsset,
    required this.fromCode,
    required this.fromCity,
    required this.fromAirport,
    required this.toCode,
    required this.toCity,
    required this.toAirport,
    required this.departTime,
    required this.arriveTime,
    required this.duration,
    required this.isDirect,
    required this.price,
    this.currency = '\$',
    required this.aircraft,
    this.travelClass = 'Economy',
    this.baggageKg = 20,
    this.isBest = false,
  });
}

// ── داده‌های نمونه (موقت) — بعداً با API واقعی (Amadeus) جایگزین می‌شه ──
final List<FlightModel> mockFlights = [
  const FlightModel(
    id: 'fz505',
    airlineName: 'Flydubai',
    airlineCode: 'FZ',
    flightNumber: 'FZ 505',
    airlineLogoAsset: 'assets/icons/airline_flydubai.png',
    fromCode: 'KBL',
    fromCity: 'Kabul',
    fromAirport: 'Hamid Karzai International Airport',
    toCode: 'DXB',
    toCity: 'Dubai',
    toAirport: 'Dubai International Airport',
    departTime: '08:30',
    arriveTime: '11:00',
    duration: '2h 30m',
    isDirect: true,
    price: 210,
    aircraft: 'Boeing 737-800',
    isBest: true,
  ),
  const FlightModel(
    id: 'ek611',
    airlineName: 'Emirates',
    airlineCode: 'EK',
    flightNumber: 'EK 611',
    airlineLogoAsset: 'assets/icons/airline_emirates.png',
    fromCode: 'KBL',
    fromCity: 'Kabul',
    fromAirport: 'Hamid Karzai International Airport',
    toCode: 'DXB',
    toCity: 'Dubai',
    toAirport: 'Dubai International Airport',
    departTime: '13:45',
    arriveTime: '16:25',
    duration: '2h 10m',
    isDirect: true,
    price: 295,
    aircraft: 'Boeing 777-300ER',
  ),
  const FlightModel(
    id: 'g9671',
    airlineName: 'Air Arabia',
    airlineCode: 'G9',
    flightNumber: 'G9 671',
    airlineLogoAsset: 'assets/icons/airline_airarabia.png',
    fromCode: 'KBL',
    fromCity: 'Kabul',
    fromAirport: 'Hamid Karzai International Airport',
    toCode: 'DXB',
    toCity: 'Dubai',
    toAirport: 'Dubai International Airport',
    departTime: '09:15',
    arriveTime: '11:45',
    duration: '2h 30m',
    isDirect: true,
    price: 185,
    aircraft: 'Airbus A320',
  ),
];
