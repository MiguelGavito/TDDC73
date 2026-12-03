String getCardType(String number) {
  if (RegExp(r'^4').hasMatch(number)) return 'visa';
  if (RegExp(r'^(34|37)').hasMatch(number)) return 'amex';
  if (RegExp(r'^5[1-5]').hasMatch(number)) return 'mastercard';
  if (RegExp(r'^6011').hasMatch(number)) return 'discover';
  if (RegExp(r'^9792').hasMatch(number)) return 'troy';
  return 'visa';
}
