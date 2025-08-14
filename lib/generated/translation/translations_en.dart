// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'translations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class TranslationsEn extends Translations {
  TranslationsEn([String locale = 'en']) : super(locale);

  @override
  String get password => 'Password';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get forgetPassword => 'Forget Password';

  @override
  String get continuE => 'Continue';

  @override
  String get retry => 'Retry';

  @override
  String get success => 'Success';

  @override
  String get accessDetails => 'Access Details';

  @override
  String get errorMessage => 'OOPS! Something went wrong';

  @override
  String get accessDeniedMessage =>
      'Access Denied, You have insufficient privileges';

  @override
  String get noInternetConnection => 'No internet connection';

  @override
  String get connectionTimeOut => 'Connection timeout';

  @override
  String get unauthenticatedMessage => 'Session is Expired!';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get cancel => 'Cancel';

  @override
  String get search => 'Search';

  @override
  String get done => 'Done';

  @override
  String get fieldRequiredMessage => 'Required Field';

  @override
  String get codeIsRequired => 'Code is required';

  @override
  String
  get yourPasswordMustBeAtLeast8charactersLongAndContainAtLeastLetterAndOneDigit =>
      'Your password must be at least 8 characters long and contain at least letter and one digit';

  @override
  String get shouldContainAtLeastOneCapitalLetter =>
      'Should contain at least one capital letter';

  @override
  String get shouldContainAtLeastOneSmallLetter =>
      'Should contain at least one small letter';

  @override
  String get shouldContainAtLeastOneSmallLetterAndOneCapitalLetter =>
      'capital letter and small letter';

  @override
  String get shouldContainAtLeast8Characters => 'at least 8 character';

  @override
  String get shouldContainAtLeastOneSymbol => 'at least one symbol';

  @override
  String get matchedPassword => 'matched password';

  @override
  String get phone => 'phone';

  @override
  String get save => 'Save';

  @override
  String get syp => 'Syp';

  @override
  String get submit => 'Submit';

  @override
  String get noData => 'No Data';
}
