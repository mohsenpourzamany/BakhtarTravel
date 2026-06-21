class CurrencyModel {
  final String code;     // USD
  final String name;     // US Dollar
  final String symbol;   // $
  final String flag;     // 🇺🇸

  const CurrencyModel({
    required this.code,
    required this.name,
    required this.symbol,
    required this.flag,
  });

  String get label => '$code - $name';
}

const List<CurrencyModel> supportedCurrencies = [
  CurrencyModel(code: 'USD', name: 'US Dollar', symbol: '\$', flag: '🇺🇸'),
  CurrencyModel(code: 'EUR', name: 'Euro', symbol: '€', flag: '🇪🇺'),
  CurrencyModel(code: 'GBP', name: 'British Pound', symbol: '£', flag: '🇬🇧'),
  CurrencyModel(code: 'AED', name: 'UAE Dirham', symbol: 'د.إ', flag: '🇦🇪'),
  CurrencyModel(code: 'AFN', name: 'Afghan Afghani', symbol: '؋', flag: '🇦🇫'),
  CurrencyModel(code: 'TRY', name: 'Turkish Lira', symbol: '₺', flag: '🇹🇷'),
  CurrencyModel(code: 'SAR', name: 'Saudi Riyal', symbol: '﷼', flag: '🇸🇦'),
  CurrencyModel(code: 'INR', name: 'Indian Rupee', symbol: '₹', flag: '🇮🇳'),
  CurrencyModel(code: 'RUB', name: 'Russian Ruble', symbol: '₽', flag: '🇷🇺'),
];
