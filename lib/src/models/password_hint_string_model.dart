/// Texts shown by the password rule hints of `AssistiveUITextField`.
///
/// Change these strings to translate the rules.
class PasswordHintString {
  /// Text of the rule for the minimum length.
  const PasswordHintString({
    this.hasMinLengthEight = 'Contains at least 8 characters',
    this.hasOneLowercase = 'Contains at least 1 lowercase character',
    this.hasOneUppercase = 'Contains at least 1 uppercase character',
    this.hasOneNumber = 'Contains at least 1 number',
    this.hasOneSymbol = 'Contains at least 1 special character',
    this.errorPasswordRequirementsNotMeet =
        'The password does not meet the requirements.',
  });

  /// Text shown when the password has at least 8 characters.
  final String hasMinLengthEight;

  /// Text shown when the password has a lowercase letter.
  final String hasOneLowercase;

  /// Text shown when the password has an uppercase letter.
  final String hasOneUppercase;

  /// Text shown when the password has a number.
  final String hasOneNumber;

  /// Text shown when the password has a special character.
  final String hasOneSymbol;

  /// Error text used when one of the rules fails.
  final String errorPasswordRequirementsNotMeet;
}
