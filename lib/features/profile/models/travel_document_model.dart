enum DocumentType { passport, visa, ticket, voucher, other }
enum DocumentStatus { valid, upcoming, expired }

class TravelDocumentModel {
  final String id;
  final DocumentType type;
  final String title;        // Passport / UAE Tourist Visa / Flight Ticket / Hotel Voucher
  final String number;       // Q12345678 / 123456789 — برای پاسپورت و ویزا
  final String? holderName;  // Ahmad Rezai
  final String? route;       // KBL → DXB — برای بلیط
  final String? subInfo;     // 15 Jun 2025 • EK 0723 • Economy Class
  final String? linkedName;  // Atlantis The Palm — برای واچر هتل
  final String? location;    // Dubai, UAE
  final String? dateRange;   // 15 – 20 Jun 2025
  final String expiryLabel;  // Expires on / تاریخ مرتبط
  final String expiryDate;   // 25 Dec 2028
  final DocumentStatus status;
  final String badgeCode;    // PASSPORT / VISA / UAE — متن روی کارت رنگی

  const TravelDocumentModel({
    required this.id,
    required this.type,
    required this.title,
    this.number = '',
    this.holderName,
    this.route,
    this.subInfo,
    this.linkedName,
    this.location,
    this.dateRange,
    this.expiryLabel = 'Expires on',
    this.expiryDate = '',
    required this.status,
    required this.badgeCode,
  });
}

final List<TravelDocumentModel> mockDocuments = [
  const TravelDocumentModel(
    id: 'doc1',
    type: DocumentType.passport,
    title: 'Passport',
    number: 'Q12345678',
    holderName: 'Ahmad Rezai',
    expiryDate: '25 Dec 2028',
    status: DocumentStatus.valid,
    badgeCode: 'PASSPORT',
  ),
  const TravelDocumentModel(
    id: 'doc2',
    type: DocumentType.visa,
    title: 'UAE Tourist Visa',
    number: '123456789',
    expiryDate: '15 Aug 2025',
    status: DocumentStatus.valid,
    badgeCode: 'UAE',
  ),
  const TravelDocumentModel(
    id: 'doc3',
    type: DocumentType.ticket,
    title: 'Flight Ticket',
    route: 'KBL → DXB',
    subInfo: '15 Jun 2025  •  EK 0723  •  Economy Class',
    status: DocumentStatus.upcoming,
    badgeCode: 'KBL → DXB',
  ),
  const TravelDocumentModel(
    id: 'doc4',
    type: DocumentType.voucher,
    title: 'Hotel Voucher',
    linkedName: 'Atlantis The Palm',
    location: 'Dubai, UAE',
    dateRange: '15 – 20 Jun 2025',
    status: DocumentStatus.upcoming,
    badgeCode: 'HOTEL',
  ),
];
