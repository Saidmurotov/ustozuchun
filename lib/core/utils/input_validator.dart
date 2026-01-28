/// Input validation utilities
class InputValidator {
  /// Validate email format
  static bool isValidEmail(String email) {
    const pattern =
        r'^[a-zA-Z0-9.!#$%&\'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,253}[a-zA-Z0-9])?)*$';
    final regExp = RegExp(pattern);
    return regExp.hasMatch(email);
  }

  /// Validate password strength
  /// Returns null if valid, error message if invalid
  static String? validatePassword(String password) {
    if (password.isEmpty) {
      return 'Parol talab qilinadi';
    }

    if (password.length < 6) {
      return 'Parol kamida 6 belgi bo\'lishi kerak';
    }

    if (password.length > 50) {
      return 'Parol maksimal 50 belgi bo\'lishi kerak';
    }

    return null;
  }

  /// Check if password is strong
  static bool isStrongPassword(String password) {
    // Must contain at least one uppercase, one lowercase, one digit, one special char
    const pattern = r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$';
    final regExp = RegExp(pattern);
    return regExp.hasMatch(password);
  }

  /// Validate phone number for Uzbekistan
  /// Accepts: +998XXXXXXXXX, 998XXXXXXXXX, 0XXXXXXXXX
  static bool isValidPhoneNumber(String phoneNumber) {
    // Remove all non-digit characters except +
    String cleaned = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');

    // Remove + if present
    if (cleaned.startsWith('+')) {
      cleaned = cleaned.substring(1);
    }

    // Normalize to 998 format
    if (cleaned.startsWith('0')) {
      cleaned = '998' + cleaned.substring(1);
    } else if (!cleaned.startsWith('998')) {
      cleaned = '998' + cleaned;
    }

    // Must be exactly 12 digits starting with 998
    // and second digit should be 1-9 (not 0)
    return RegExp(r'^998[1-9]\d{8}$').hasMatch(cleaned);
  }

  /// Validate username
  /// Must be 3-20 characters, alphanumeric and underscores only
  static bool isValidUsername(String username) {
    const pattern = r'^[a-zA-Z0-9_]{3,20}$';
    final regExp = RegExp(pattern);
    return regExp.hasMatch(username);
  }

  /// Validate name field
  /// Must be 2-100 characters
  static bool isValidName(String name) {
    return name.isNotEmpty && name.length >= 2 && name.length <= 100;
  }

  /// Validate URL format
  static bool isValidUrl(String url) {
    try {
      Uri.parse(url);
      return url.startsWith('http://') || url.startsWith('https://');
    } catch (e) {
      return false;
    }
  }

  /// Validate credit card number (Luhn algorithm)
  static bool isValidCreditCardNumber(String cardNumber) {
    cardNumber = cardNumber.replaceAll(RegExp(r'\s'), '');

    if (!RegExp(r'^\d{13,19}$').hasMatch(cardNumber)) {
      return false;
    }

    int sum = 0;
    int isEven = 0;

    for (int i = cardNumber.length - 1; i >= 0; i--) {
      int digit = int.parse(cardNumber[i]);

      if (isEven == 1) {
        digit *= 2;
        if (digit > 9) {
          digit -= 9;
        }
      }

      sum += digit;
      isEven = 1 - isEven;
    }

    return sum % 10 == 0;
  }

  /// Validate empty string
  static bool isEmpty(String? value) {
    return value == null || value.trim().isEmpty;
  }

  /// Validate string not empty
  static bool isNotEmpty(String? value) {
    return !isEmpty(value);
  }

  /// Validate string length
  static bool isValidLength(String value, {required int min, required int max}) {
    return value.length >= min && value.length <= max;
  }

  /// Validate numeric string
  static bool isNumeric(String value) {
    return RegExp(r'^\d+$').hasMatch(value);
  }

  /// Validate alphanumeric string (letters and numbers only)
  static bool isAlphaNumeric(String value) {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value);
  }

  /// Validate that string contains only letters
  static bool isAlphabetic(String value) {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(value);
  }

  /// Validate date format (YYYY-MM-DD)
  static bool isValidDateFormat(String date) {
    try {
      DateTime.parse(date);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Get error message for email
  static String? getEmailErrorMessage(String email) {
    if (isEmpty(email)) {
      return 'Email talab qilinadi';
    }
    if (!isValidEmail(email)) {
      return 'Email noto\'g\'ri';
    }
    return null;
  }

  /// Get error message for phone
  static String? getPhoneErrorMessage(String phone) {
    if (isEmpty(phone)) {
      return 'Telefon raqami talab qilinadi';
    }
    if (!isValidPhoneNumber(phone)) {
      return 'Telefon raqami noto\'g\'ri';
    }
    return null;
  }

  /// Get error message for name
  static String? getNameErrorMessage(String name) {
    if (isEmpty(name)) {
      return 'Ism talab qilinadi';
    }
    if (!isValidName(name)) {
      return 'Ism 2-100 belgi bo\'lishi kerak';
    }
    return null;
  }

  /// Get error message for password
  static String? getPasswordErrorMessage(String password) {
    return validatePassword(password);
  }

  /// Get error message for username
  static String? getUsernameErrorMessage(String username) {
    if (isEmpty(username)) {
      return 'Foydalanuvchi nomi talab qilinadi';
    }
    if (!isValidUsername(username)) {
      return 'Foydalanuvchi nomi 3-20 belgi (harf, raqam, pastki chiziq)';
    }
    return null;
  }
}
