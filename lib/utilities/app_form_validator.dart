import 'package:gt_mobile_foundation/foundation.dart';

/// {@category Utilities}
/// Provides a comprehensive suite of static methods for validating form inputs
/// such as emails, passwords, dates, amounts, and custom regex patterns.
class AppValidators {
  static bool _isEmpty(String? text) => !text.hasValue;

  /// Whether the amount in [value] has more than [decimalDigits] digits after
  /// its decimal point.
  static bool _exceedsDecimals(String value, int decimalDigits) {
    final parts = value.replaceAll(AppRegex.nonAmount, "").split('.');
    return parts.length > 1 && parts.last.length > decimalDigits;
  }

  static AppConfigStrings get strings {
    return locator<AppConfig>().strings;
  }

  /// Validates a [password] ensuring it's not empty and meets the [minLength] requirement.
  static String? passwordValidator(
    String? password, {
    String? errorMessage,
    String? emptyMessage,
    bool isRequired = true,
    int minLength = 3,
  }) {
    final isEmpty = _isEmpty(password);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.passwordRequired.tr();
    }

    if ((password?.length ?? 0) < minLength) {
      return errorMessage ??
          strings.passwordMustHaveNChars.tr({"num": "$minLength"});
    }

    return null;
  }

  /// Validates that [base] matches [comparison].
  static String? matchValidator(
    String? base,
    String? comparison, {
    String? errorMessage,
    String? emptyMessage,

    bool isRequired = true,
  }) {
    final isEmpty = _isEmpty(base);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    if (base != comparison) return errorMessage ?? strings.fieldsDontMatch.tr();

    return null;
  }

  /// Validates the [email] format using regex.
  static String? emailValidator(
    String? email, {
    String? errorMessage,
    String? emptyMessage,
    bool isRequired = true,
  }) {
    final isEmpty = _isEmpty(email);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    if (!AppRegex.mailRegEx.hasMatch(email!)) {
      return errorMessage ?? strings.provideValidEmail.tr();
    }

    return null;
  }

  /// Validates the [url] format using regex.
  static String? urlValidator(
    String? url, {
    String? errorMessage,
    String? emptyMessage,
    bool isRequired = true,
  }) {
    final isEmpty = _isEmpty(url);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    if (!AppRegex.urlRegex.hasMatch(url!)) {
      return errorMessage ?? strings.invalidUrl.tr();
    }

    return null;
  }

  /// Validates that [tel] is a phone number for the country [countryCode]
  /// dials, such as `+234` or a [Country.countryCode].
  ///
  /// Accepts what [AppTextFormatter.nationalPhoneDigits] can reduce to a
  /// national number of the right length: [nationalLength] when given,
  /// otherwise the country's mobile lengths. An empty [countryCode] means
  /// [AppConfig.countryCode].
  static String? phoneValidator(
    String? tel, {
    String? errorMessage,
    String? emptyMessage,
    String countryCode = "",
    bool isRequired = true,
    int? nationalLength,
  }) {
    final isEmpty = _isEmpty(tel);
    final hasCountryCode = countryCode.hasValue;

    if (!isRequired && (isEmpty && !hasCountryCode)) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    final isValid = AppTextFormatter.isCanonicalisablePhone(
      tel,
      dialCode: hasCountryCode ? countryCode : null,
      nationalLength: nationalLength,
    );

    if (!isValid) return errorMessage ?? strings.invalidPhone.tr();
    return null;
  }

  /// Validates a date of birth [date] against an age range.
  ///
  /// Age is counted in calendar years: the years between [date] and today,
  /// minus one if this year's birthday hasn't come yet.
  ///
  /// - [minAge] is inclusive: `minAge: 18` accepts someone whose 18th
  ///   birthday is today.
  /// - [maxAge] is exclusive: `maxAge: 18` means "under 18" and rejects
  ///   someone whose 18th birthday is today. `null` means no upper bound.
  /// - A date after today is always rejected, so `minAge: 0` accepts today's
  ///   date (a newborn) but not tomorrow's.
  ///
  /// [errorMessage] replaces every failure message except the empty one.
  /// [maxAgeErrorMessage] replaces the [maxAge] failure message and takes
  /// precedence over [errorMessage]. [now] defaults to [DateTime.now] and
  /// exists for tests.
  static String? dobValidator(
    String? date, {
    String? errorMessage,
    String? emptyMessage,
    String? maxAgeErrorMessage,
    int minAge = 18,
    int? maxAge,
    bool isRequired = true,
    DateTime? now,
  }) {
    final isEmpty = _isEmpty(date);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    final parsedDate = DateTime.tryParse(date ?? '');

    if (parsedDate == null) return errorMessage ?? strings.invalidDate.tr();

    final today = (now ?? DateTime.now()).startOfDay;
    final birthday = parsedDate.startOfDay;
    final isInFuture = birthday.isAfter(today);

    if (isInFuture) return errorMessage ?? strings.invalidDate.tr();

    final age = AppDateUtil.yearsBetween(from: birthday, to: today);

    if (age < minAge) {
      return errorMessage ?? strings.mustBeNYears.tr({"age": "$minAge"});
    }

    final isUnderMaxAge = maxAge == null || age < maxAge;

    if (isUnderMaxAge) return null;

    final maxAgeMessage = strings.mustBeUnderNYears.tr({"age": "$maxAge"});
    final fallbackMessage = errorMessage ?? maxAgeMessage;

    return maxAgeErrorMessage ?? fallbackMessage;
  }

  /// Validates a [date] string, optionally ensuring it is greater/less than [otherDate].
  static String? dateValidator(
    String? date, {
    String? errorMessage,
    String? emptyMessage,
    String? otherDate,
    bool? shouldBeGreaterThan,
    String? comparisonErrorMessage,
    bool isRequired = true,
  }) {
    final isEmpty = _isEmpty(date);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    final parsedDate = DateTime.tryParse(date ?? '');

    if (parsedDate == null) return errorMessage ?? strings.invalidDate.tr();

    if (!_isEmpty(otherDate) && shouldBeGreaterThan != null) {
      final parsedOtherDate = DateTime.tryParse(otherDate ?? '');

      if (parsedOtherDate == null) return null;

      final defaultErrorMessage =
          comparisonErrorMessage ?? errorMessage ?? strings.invalidDate.tr();

      String? message;

      if (shouldBeGreaterThan) {
        final isGreaterThan = parsedDate >= parsedOtherDate;

        message = isGreaterThan ? null : defaultErrorMessage;
      }

      if (!shouldBeGreaterThan) {
        final isLessThan = parsedDate <= parsedOtherDate;

        message = isLessThan ? null : defaultErrorMessage;
      }

      return message;
    }

    return null;
  }

  /// Validates that [data] is not empty.
  static String? required(
    String? data, {
    String? errorMessage,
    String? emptyMessage,
  }) {
    bool isEmpty = _isEmpty(data);

    if (isEmpty) return emptyMessage ?? strings.fieldRequired.tr();

    return null;
  }

  /// Validates that the [data] list is not empty.
  static String? requiredList(
    List? data, {
    String? errorMessage,
    String? emptyMessage,
  }) {
    final isEmpty = !data.hasValue;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    return null;
  }

  /// Validates that [name] is not empty.
  static String? nameValidator(
    String? name, {
    String? errorMessage,
    String? emptyMessage,
    bool isRequired = true,
  }) {
    final isEmpty = _isEmpty(name);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    return null;
  }

  /// Validates that [value] parses to a valid amount within [minAmount] and [maxAmount].
  ///
  /// An amount with more than [decimalDigits] places is invalid, since the
  /// currency cannot carry it.
  static String? amountValidator(
    String? value, {
    String? errorMessage,
    String? emptyMessage,
    String currency = AppStrings.naira,
    num? minAmount,
    num? maxAmount,
    bool isRequired = true,
    int decimalDigits = 2,
  }) {
    final isEmpty = _isEmpty(value);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    final num? amount = AppHelpers.extractAmount(value);
    if (amount == null || _exceedsDecimals(value!, decimalDigits)) {
      return errorMessage ?? strings.invalidAmount.tr();
    }
    if (minAmount != null && amount < minAmount) {
      final min = minAmount.asCurrency(currency);
      return errorMessage ?? strings.amountMinimum.tr({"amount": min});
    }
    if (maxAmount != null && amount > maxAmount) {
      final max = maxAmount.asCurrency(currency);
      return errorMessage ?? strings.amountMaximum.tr({"amount": max});
    }
    return null;
  }

  /// Validates that the numeric [value] does not exceed the provided [balance].
  ///
  /// An amount with more than [decimalDigits] places is invalid, since the
  /// currency cannot carry it.
  static String? balanceValidator(
    String? value, {
    String? errorMessage,
    String? emptyMessage,
    required num balance,
    int decimalDigits = 2,
  }) {
    final isEmpty = _isEmpty(value);

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    final num? amount = AppHelpers.extractAmount(value);
    if (amount == null || _exceedsDecimals(value!, decimalDigits)) {
      return errorMessage ?? strings.invalidAmount.tr();
    }
    if (amount > balance) {
      return errorMessage ?? strings.insufficentFunds.tr();
    }
    return null;
  }

  /// Validates that [value] parses successfully to a numeric digit.
  static String? digitValidator(
    String? value, {
    String? errorMessage,
    String? emptyMessage,
    bool isRequired = true,
  }) {
    final isEmpty = _isEmpty(value);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }
    final num? amount = AppHelpers.extractAmount(value);
    if (amount == null) {
      return errorMessage ?? strings.invalidNumber.tr();
    }
    return null;
  }

  /// Validates that [text] is exactly [length] characters long.
  ///
  /// Account numbers, BVNs, OTPs and PINs are all fixed-width, and pairing
  /// [minLength] with [maxLength] to say so takes two calls and two messages
  /// for one rule. This states the rule once.
  ///
  /// With [digitsOnly] left on, anything but `0-9` is rejected outright, so a
  /// ten-character string that is not ten digits fails on its content rather
  /// than passing on its length. Whitespace is trimmed before either check.
  static String? exactLength(
    String? text, {
    required int length,
    String? errorMessage,
    String? emptyMessage,
    bool isRequired = true,
    bool digitsOnly = true,
  }) {
    final trimmed = text?.trim();
    final isEmpty = _isEmpty(trimmed);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    final value = trimmed ?? "";

    if (digitsOnly && !AppRegex.digitsOnly.hasMatch(value)) {
      return errorMessage ?? strings.invalidNumber.tr();
    }

    if (value.length != length) {
      return errorMessage ?? strings.exactLength.tr({"num": "$length"});
    }

    return null;
  }

  /// Validates that [text] meets the minimum [length] requirement.
  static String? minLength(
    String? text, {
    String? errorMessage,
    String? emptyMessage,
    bool isRequired = true,
    int length = 6,
  }) {
    final isEmpty = _isEmpty(text?.trim());

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    if ((text?.trim().length ?? 0) < length) {
      return errorMessage ?? strings.minLength.tr({"num": "$length"});
    }

    return null;
  }

  /// Validates that [text] does not exceed the maximum [length] requirement.
  static String? maxLength(
    String? text, {
    String? errorMessage,
    String? emptyMessage,
    bool isRequired = true,
    int length = 6,
  }) {
    final isEmpty = _isEmpty(text);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) {
      return emptyMessage ?? strings.fieldRequired.tr();
    }

    if ((text?.length ?? 0) > length) {
      return errorMessage ?? strings.maxLength.tr({"num": "$length"});
    }

    return null;
  }

  /// Validates the credit card expiry [text] is not in the past.
  static String? cardExpiryValidator(
    String? text, {
    String? errorMessage,
    String? emptyMessage,
  }) {
    if (!text.hasValue) return emptyMessage ?? strings.fieldRequired.tr();

    DateTime now = DateTime.now();
    now = DateTime(now.year, now.month);
    final parsedDate = text?.fromCardExpiryTextToDate;

    if (parsedDate == null) return errorMessage ?? strings.invalidDate.tr();

    final isAfterNow = parsedDate >= now;

    if (!isAfterNow) return errorMessage ?? strings.invalidDate.tr();

    return null;
  }

  /// Validates the credit [text] (card number) format based on known card regex patterns.
  static String? cardNumberValidator(
    String? text, {
    required String errorMessage,
    String? emptyMessage,
    bool isRequired = true,
  }) {
    final number = text.value.withoutWhiteSpaceAndSpecialChar;
    final isEmpty = _isEmpty(number);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) return emptyMessage ?? strings.fieldRequired.tr();

    if (AppRegex.masterRegex.hasMatch(number)) return null;
    if (AppRegex.visaRegex.hasMatch(number)) return null;
    if (AppRegex.maestroRegex.hasMatch(number)) return null;
    if (AppRegex.jcbRegex.hasMatch(number)) return null;
    if (AppRegex.unionpayRegex.hasMatch(number)) return null;
    if (AppRegex.amexRegex.hasMatch(number)) return null;

    return errorMessage;
  }

  /// Validates the credit card [text] (CVV) format.
  static String? cvvValidator(
    String? text, {
    required String errorMessage,
    String? emptyMessage,
    bool isRequired = true,
  }) {
    final number = text.value.withoutWhiteSpaceAndSpecialChar;
    final isEmpty = _isEmpty(number);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) return emptyMessage ?? strings.fieldRequired.tr();

    if (AppRegex.cvvRegex.hasMatch(number)) return null;

    return errorMessage;
  }

  /// Validates the [text] matches the standard Nigerian BVN format.
  static String? bvnValidator(
    String? text, {
    required String errorMessage,
    String? emptyMessage,
    bool isRequired = true,
  }) {
    final number = text.value.withoutWhiteSpaceAndSpecialChar;
    final isEmpty = _isEmpty(number);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) return emptyMessage ?? strings.fieldRequired.tr();

    if (AppRegex.bvnRegex.hasMatch(number)) return null;

    return errorMessage;
  }

  /// Validates the [text] matches the standard Nigerian NUBAN format.
  static String? nubanValidator(
    String? text, {
    required String errorMessage,
    String? emptyMessage,
    bool isRequired = true,
  }) {
    final number = text.value.withoutWhiteSpaceAndSpecialChar;
    final isEmpty = _isEmpty(number);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) return emptyMessage ?? strings.fieldRequired.tr();

    if (AppRegex.nubanRegex.hasMatch(number)) return null;

    return errorMessage;
  }

  /// Validates [text] as a Nigerian postcode: a legacy six-digit code
  /// (`100001`) or a NIPOST digital one (`EK 01 A03 FK 01`), with or without
  /// spaces or hyphens, in any case.
  ///
  /// Accepts what [AppTextFormatter.canonicalPostcode] can read; save that
  /// canonical form rather than what was typed. Whether the code exists is
  /// not checked.
  static String? postcodeValidator(
    String? text, {
    required String errorMessage,
    String? emptyMessage,
    bool isRequired = true,
  }) {
    final isEmpty = _isEmpty(text);

    if (!isRequired && isEmpty) return null;

    if (isEmpty) return emptyMessage ?? strings.fieldRequired.tr();

    final postcode = AppTextFormatter.canonicalPostcode(text);

    if (postcode != null) return null;

    return errorMessage;
  }

  /// Validates an optional transfer narration.
  ///
  /// An empty or null narration is valid. Otherwise every character must be
  /// an [AppRegex.narrationCharacter], and the narration at most [maxLength]
  /// characters long. [AppNarrationFormatter] keeps typed and pasted text
  /// inside the rule; this catches text set on the field another way, such as
  /// a prefilled or restored note.
  static String? narrationValidator(
    String? text, {
    required String errorMessage,
    int maxLength = AppNarrationFormatter.maxLength,
  }) {
    if (_isEmpty(text)) return null;

    final narration = text!;

    if (narration.length > maxLength) return errorMessage;

    if (AppRegex.narration.hasMatch(narration)) return null;

    return errorMessage;
  }
}
