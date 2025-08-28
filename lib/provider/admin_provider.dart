import 'package:flutter_riverpod/flutter_riverpod.dart';

final nameValidatorProvider = Provider<String>((ref) {
  // Add your validation logic here
  return 'Please enter your name.';
});

final categoryValidatorProvider = Provider<String>((ref) {
  // Add your validation logic here
  return 'Please enter a valid category name.';
});

final emailValidatorProvider = Provider<String>((ref) {
  // Add your validation logic here
  return 'Please enter a valid email address.';
});

final selectedOptionProvider = StateProvider<String>((ref) => 'Option 1');
// Define a provider for OTP validation
final otpValidatorProvider = Provider<String>((ref) {
  return 'Please enter a valid digit.';
});

final otpErrorProvider = StateProvider<String?>((ref) => null);

// Address validators
final address1ValidatorProvider = Provider<String>((ref) {
  // Add your validation logic here
  return 'Please enter your address line 1.';
});

final address2ValidatorProvider = Provider<String>((ref) {
  // Optional: You can decide if address2 needs validation or can be left empty
  return '';
});

final cityValidatorProvider = Provider<String>((ref) {
  // Add your validation logic here
  return 'Please enter your city.';
});
final stateValidatorProvider = Provider<String>((ref) {
  // Add your validation logic here
  return 'Please enter your state.';
});

final pinCodeValidatorProvider = Provider<String>((ref) {
  // Add your validation logic here
  return 'Please enter a valid pin code.';
});

final countryValidatorProvider = Provider<String>((ref) {
  // Add your validation logic here
  return 'Please enter your country.';
});

final spotNameValidatorProvider = Provider<String>((ref) {
  // Add your validation logic here
  return 'Please enter parking spot name.';
});

final spotSizeLengthValidatorProvider = Provider<String>((ref) {
  // Add your validation logic here
  return 'Please enter spot length .';
});

final spotSizeWidthValidatorProvider = Provider<String>((ref) {
  // Add your validation logic here
  return 'Please enter spot width.';
});
