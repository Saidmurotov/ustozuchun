/// Phone number formatting utility for Uzbekistan phone numbers
class PhoneNumberFormatter {
  /// Format phone number to readable format
  /// Input: 998901234567 or +998901234567 or 0901234567
  /// Output: +998 90 123 45 67
  static String format(String phoneNumber) {
    // Remove all non-digit characters except +
    String cleaned = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');

    // Remove + if present
    if (cleaned.startsWith('+')) {
      cleaned = cleaned.substring(1);
    }

    // Ensure it starts with 998 (country code)
    if (cleaned.startsWith('0')) {
      cleaned = '998' + cleaned.substring(1);
    } else if (!cleaned.startsWith('998')) {
      cleaned = '998' + cleaned;
    }

    // Format: +998 90 123 45 67
    if (cleaned.length >= 12) {
      return '+${cleaned.substring(0, 3)} ${cleaned.substring(3, 5)} ${cleaned.substring(5, 8)} ${cleaned.substring(8, 10)} ${cleaned.substring(10)}';
    }

    return '+$cleaned';
  }

  /// Normalize phone number to standard format
  /// Returns: 998901234567 (without +)
  static String normalize(String phoneNumber) {
    // Remove all non-digit characters except +
    String cleaned = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');

    // Remove + if present
    if (cleaned.startsWith('+')) {
      cleaned = cleaned.substring(1);
    }

    // Ensure it starts with 998 (country code)
    if (cleaned.startsWith('0')) {
      cleaned = '998' + cleaned.substring(1);
    } else if (!cleaned.startsWith('998')) {
      cleaned = '998' + cleaned;
    }

    return cleaned;
  }

  /// Get only the subscriber part (after country code)
  /// Input: +998901234567
  /// Output: 901234567
  static String getSubscriberNumber(String phoneNumber) {
    final normalized = normalize(phoneNumber);
    if (normalized.length >= 12) {
      return normalized.substring(3);
    }
    return normalized;
  }

  /// Validate phone number format for Uzbekistan
  /// Accepts: +998XXXXXXXXX, 998XXXXXXXXX, 0XXXXXXXXX
  static bool isValid(String phoneNumber) {
    final normalized = normalize(phoneNumber);
    // Must be exactly 12 digits starting with 998
    // and second digit should be 1-9 (not 0)
    return RegExp(r'^998[1-9]\d{8}$').hasMatch(normalized);
  }

  /// Get country code
  static String getCountryCode(String phoneNumber) {
    final normalized = normalize(phoneNumber);
    if (normalized.length >= 3) {
      return normalized.substring(0, 3);
    }
    return normalized;
  }

  /// Get region code (first digit after country code)
  static String getRegionCode(String phoneNumber) {
    final normalized = normalize(phoneNumber);
    if (normalized.length >= 4) {
      return normalized.substring(3, 4);
    }
    return '';
  }

  /// Get operator code (first two digits after country code)
  static String getOperatorCode(String phoneNumber) {
    final normalized = normalize(phoneNumber);
    if (normalized.length >= 5) {
      return normalized.substring(3, 5);
    }
    return '';
  }
}
