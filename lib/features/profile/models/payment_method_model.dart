class PaymentMethodModel {
  final String id;
  final String type;        // visa / mastercard / paypal / apple_pay / wallet
  final String title;       // Visa ending in 4242
  final String subtitle;    // Expires 12/26
  final bool isDefault;

  const PaymentMethodModel({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    this.isDefault = false,
  });
}

final List<PaymentMethodModel> mockPaymentMethods = [
  const PaymentMethodModel(
    id: 'pm1',
    type: 'visa',
    title: 'Visa ending in 4242',
    subtitle: 'Expires 12/26',
    isDefault: true,
  ),
  const PaymentMethodModel(
    id: 'pm2',
    type: 'mastercard',
    title: 'Mastercard ending in 8888',
    subtitle: 'Expires 09/27',
  ),
  const PaymentMethodModel(
    id: 'pm3',
    type: 'paypal',
    title: 'PayPal',
    subtitle: 'ahmad.rezai@email.com',
  ),
  const PaymentMethodModel(
    id: 'pm4',
    type: 'apple_pay',
    title: 'Apple Pay',
    subtitle: 'Linked with Apple Wallet',
  ),
  const PaymentMethodModel(
    id: 'pm5',
    type: 'wallet',
    title: 'Bakhtar Wallet',
    subtitle: 'Balance: \$320.50',
  ),
];
