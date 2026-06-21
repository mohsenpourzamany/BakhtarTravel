/// انواع رزرو
enum BookingType { hotel, flight, tour, transfer }

enum BookingStatus { upcoming, completed, cancelled }

/// مدل یک رزرو در My Bookings
class BookingModel {
  final String id;
  final BookingType type;
  final BookingStatus status;
  final String title;          // Ramada by Wyndham Dubai / DXB → IST
  final String subtitle;       // Dubai, UAE / Dubai, UAE → Istanbul, Turkey
  final String dateInfo;       // 22 – 25 May 2025 • 3 Nights
  final String extraInfo;      // 2 Adults • 1 Room / Booking Ref: BKTR-84562
  final double total;
  final String imageUrl;
  final String? bookingRef;

  const BookingModel({
    required this.id,
    required this.type,
    required this.status,
    required this.title,
    required this.subtitle,
    required this.dateInfo,
    required this.extraInfo,
    required this.total,
    required this.imageUrl,
    this.bookingRef,
  });

  String get typeLabel {
    switch (type) {
      case BookingType.hotel:
        return 'Hotel';
      case BookingType.flight:
        return 'Flight';
      case BookingType.tour:
        return 'Tour';
      case BookingType.transfer:
        return 'Transfer';
    }
  }
}

// ── داده نمونه — بعداً از Supabase (جدول bookings) خونده می‌شه ──
final List<BookingModel> mockBookings = [
  const BookingModel(
    id: 'bk1',
    type: BookingType.hotel,
    status: BookingStatus.upcoming,
    title: 'Ramada by Wyndham Dubai',
    subtitle: 'Dubai, United Arab Emirates',
    dateInfo: '22 – 25 May 2025  •  3 Nights',
    extraInfo: '2 Adults  •  1 Room',
    total: 320,
    imageUrl: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400',
  ),
  const BookingModel(
    id: 'bk2',
    type: BookingType.flight,
    status: BookingStatus.upcoming,
    title: 'DXB  →  IST',
    subtitle: 'Dubai, UAE  →  Istanbul, Turkey',
    dateInfo: '15 Jun 2025  •  08:45 AM',
    extraInfo: 'Booking Ref: BKTR-84562',
    total: 450,
    imageUrl: 'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=400',
    bookingRef: 'BKTR-84562',
  ),
  const BookingModel(
    id: 'bk3',
    type: BookingType.tour,
    status: BookingStatus.upcoming,
    title: 'Cappadocia Red Tour',
    subtitle: 'Cappadocia, Turkey',
    dateInfo: '18 Jun 2025  •  1 Day Tour',
    extraInfo: '2 Adults',
    total: 120,
    imageUrl: 'https://images.unsplash.com/photo-1517760444937-f6397edcbbcd?w=400',
  ),
  const BookingModel(
    id: 'bk4',
    type: BookingType.transfer,
    status: BookingStatus.upcoming,
    title: 'Airport Transfer',
    subtitle: 'Dubai International Airport (DXB)',
    dateInfo: '22 May 2025  •  10:30 AM',
    extraInfo: 'Booking Ref: BKTR-98456',
    total: 35,
    imageUrl: 'https://images.unsplash.com/photo-1556122071-e404eaedb77f?w=400',
    bookingRef: 'BKTR-98456',
  ),
];
