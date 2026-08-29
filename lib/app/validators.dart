import 'package:email_validator/email_validator.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

class Validators {
  static String? validateEmail (String? value){
    if (EmailValidator.validate(value ?? '') == false) {
      return 'Enter a valid email';
    }
    return null;
  }

  static String? validateText (String? value, {String? massage}){
    if (value == null || value.trim().isEmpty) {
      return massage ?? 'Enter a valid value';
    }
    return null;
  }


  static String? validatePhoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter your phone number';
    }

    try {
      final phone = PhoneNumber.parse(value);
      if (!phone.isValid()) {
        return 'Enter a valid phone number';
      }
    } catch (_) {
      return 'Enter a valid phone number';
    }

    return null;
  }

  static String? validatePassword (String? value){
    if (value == null) {
      return  'Enter your password';
    }
    else if (value.length < 7){
      return 'Enter the password more than 6 numbers';
    }
    return null;
  }
}


