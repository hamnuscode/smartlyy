class CurrencyModel {
  final String flag;
  final String code;
  final String symbol;
  final String amount;
  final String rate;
  final String change;

  const CurrencyModel({
    required this.flag,
    required this.code,
    required this.symbol,
    required this.amount,
    required this.rate,
    this.change = '',
  });

  static const List<CurrencyModel> defaults = [
    CurrencyModel(flag: '🇺🇸', code: 'USD', symbol: '\$',    amount: '1,200.00', rate: '1 USD = Rs 279.85', change: '+0.2%'),
    CurrencyModel(flag: '🇬🇧', code: 'GBP', symbol: '£',    amount: '2,450.00', rate: '1 GBP = Rs 356.20', change: '+0.4%'),
    CurrencyModel(flag: '🇪🇺', code: 'EUR', symbol: '€',    amount: '980.00',   rate: '1 EUR = Rs 310.45', change: '+0.6%'),
    CurrencyModel(flag: '🇸🇦', code: 'SAR', symbol: '﷼',   amount: '5,500.00', rate: '1 SAR = Rs 74.50',  change: '0.0%'),
    CurrencyModel(flag: '🇦🇪', code: 'AED', symbol: 'د.إ', amount: '8,200.00', rate: '1 AED = Rs 76.10',  change: '-0.1%'),
    CurrencyModel(flag: '🇵🇰', code: 'PKR', symbol: 'Rs',  amount: '125,000',  rate: '1 PKR = Rs 1.00',  change: ''),
  ];

  static const List<CurrencyModel> sendCurrencies = [
    CurrencyModel(flag: '🇬🇧', code: 'GBP', symbol: '£',    amount: '2,450.00', rate: '1 GBP = Rs 356.20'),
    CurrencyModel(flag: '🇺🇸', code: 'USD', symbol: '\$',    amount: '1,200.00', rate: '1 USD = Rs 279.85'),
    CurrencyModel(flag: '🇦🇪', code: 'AED', symbol: 'د.إ', amount: '8,200.00', rate: '1 AED = Rs 76.10'),
    CurrencyModel(flag: '🇪🇺', code: 'EUR', symbol: '€',    amount: '980.00',   rate: '1 EUR = Rs 310.45'),
    CurrencyModel(flag: '🇸🇦', code: 'SAR', symbol: '﷼',   amount: '5,500.00', rate: '1 SAR = Rs 74.50'),
  ];
}
