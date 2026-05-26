class RecipientModel {
  final String initials;
  final String name;
  final String bank;
  final String handle;
  final String flag;
  final String currency;

  const RecipientModel({
    required this.initials,
    required this.name,
    required this.bank,
    required this.handle,
    this.flag = '🇵🇰',
    this.currency = 'PKR',
  });

  static const List<RecipientModel> defaults = [
    RecipientModel(initials: 'AK', name: 'Ahmad Khan',  bank: 'HBL ****4521',        handle: '@ahmadkhan'),
    RecipientModel(initials: 'BS', name: 'Bilal Saeed', bank: 'UBL ****6743',        handle: '@bilalsaeed'),
    RecipientModel(initials: 'FA', name: 'Fatima Ali',  bank: 'MCB ****7832',        handle: '@fatimaali'),
    RecipientModel(initials: 'HR', name: 'Hassan Raza', bank: 'Bank Islami ****1290', handle: '@hassanraza'),
  ];
}
