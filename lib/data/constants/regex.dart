/// {@category Data}
/// A centralized repository of regular expressions for form validation and string parsing.
class AppRegex {
  static final mailRegEx = RegExp(
    r"\b[\w\d\W\D]+(?:@(?:[\w\d\W\D]+(?:\.(?:[\w\d\W\D]+))))\b",
  );

  /// A single ASCII filename of 1-255 characters, beginning with a letter or
  /// digit and ending without a dot. The final assertion rejects trailing
  /// line breaks as well as path separators and other disallowed characters.
  /// Also check [windowsReservedFileNameRegex] for portable filesystem use.
  static final portableFileNameRegex = RegExp(
    r'^[A-Za-z0-9](?:[A-Za-z0-9_.-]{0,253}[A-Za-z0-9_-])?(?![\s\S])',
  );

  /// Windows device names, including names followed by an extension.
  static final windowsReservedFileNameRegex = RegExp(
    r'^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\.|$)',
    caseSensitive: false,
  );

  /// Unix or Windows line endings.
  static final lineBreakRegex = RegExp(r'\r?\n');

  static final starRegex = RegExp(r'\*$');
  static final syriacScriptRegex = RegExp(
    r'[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF\u0591-\u05C7\u05D0-\u05EA\u05F0-\u05F4]',
    unicode: true,
  );
  static final rtlScriptRegex = RegExp(
    r'[\u0590-\u08FF\uFB50-\uFDFF\uFE70-\uFEFF]',
    unicode: true,
    multiLine: true,
  );
  static final passwordRegEx = RegExp(
    r"(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[^a-zA-Z0-9]).{8,}",
  );
  static final space = RegExp(r"\s+");
  static final specialCharRegEx = RegExp(r"[^A-Za-z0-9]+");
  static final eightCharRegEx = RegExp(r".{8,}");
  static final phoneRegex = RegExp(r"^(\+[0-9]{1,4}\s)?[0-9]{5,15}$");

  /// The characters a phone number may be written with: digits, spaces,
  /// brackets, dots and hyphens, after an optional leading `+`.
  static final phoneCharacters = RegExp(r"^\+?[\d\s().-]+$");
  static final imageRegex = RegExp(
    r"\.(gif|jp(e)?g|tif(f)?|png|webp|bmp|heic)$",
  );
  static final urlRegex = RegExp(
    r"^https?:\/\/(?:www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b(?:[-a-zA-Z0-9()@:%_\+.~#?&\/=]*)$",
  );
  static final globalUrlRegEx = RegExp(
    r"https?:\/\/(?:www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b(?:[-a-zA-Z0-9()@:%_\+.~#?&\/=]*)",
    caseSensitive: false,
    multiLine: true,
  );
  static final xmlRegex = RegExp(r"<.+?>");
  static final hashTagRegex = RegExp(
    r"(?<text>\#[\w\d(_)]+\b)",
    multiLine: true,
    caseSensitive: false,
  );
  static final hashTagInputRegex = RegExp(
    r"^(\#)?[\w\d(_)]+\b",
    multiLine: true,
    caseSensitive: false,
  );
  static final lowercaseRegEx = RegExp(r"[a-z]+");
  static final uppercaseRegEx = RegExp(r"[A-Z]+");
  static final xmlRegEx = RegExp(
    r"((<\w+>(.*)?<\/\w+>)|<\w+>|(<\s*\/?[^>]*>))",
    caseSensitive: false,
    multiLine: true,
  );
  static final digitRegEx = RegExp(r"\d+");

  /// Every character that is not a digit, for reducing a typed value —
  /// a phone number, an account number — to the digits it carries.
  static final nonDigits = RegExp(r"[^\d]");

  /// Every character that is neither a digit nor a decimal point, for
  /// reducing a typed or formatted amount to the number it carries.
  static final nonAmount = RegExp(r"[^0-9.]");

  /// Every character that is neither a digit, a decimal point nor a minus
  /// sign, for reducing a value to the signed number it carries.
  static final nonSignedAmount = RegExp(r"[^0-9.\-]");

  /// A leading currency symbol or `N` for naira, as typed before an amount.
  static final currencyPrefix = RegExp(r"(\$|£|€|N)");

  /// A value made only of digits, with at least one.
  static final digitsOnly = RegExp(r"^\d+$");

  /// A letter in any script, for rejecting it from a numeric field.
  static final letter = RegExp(r"\p{L}", unicode: true);

  /// What marks a string as an HTML page rather than a message.
  static final htmlMarkup = RegExp(
    r"^\s*<|<html|<!doctype",
    caseSensitive: false,
  );

  /// The MIME type declared at the start of a `data:` URI, in group 1.
  static final dataUriMimeType = RegExp(
    r"^data:([\w.+-]+/[\w.+-]+)[;,]",
    caseSensitive: false,
  );

  /// A URI scheme such as `https:` or `content:` at the start of a string.
  static final uriScheme = RegExp(r"^[a-z][a-z0-9+.-]+:", caseSensitive: false);

  /// The start of a URI's query or fragment.
  static final uriQueryOrFragment = RegExp(r"[?#]");

  /// A forward or back slash between path segments.
  static final pathSeparator = RegExp(r"[\\/]");

  /// A MIME type in the `application/` family.
  static final applicationMimeType = RegExp(r"^application/[\w.+-]+$");

  /// The zeros at the start of a string of digits.
  static final leadingZeros = RegExp(r"^0+");

  /// Each position in a run of digits where a thousands separator belongs.
  static final thousandsBoundary = RegExp(r"\B(?=(\d{3})+(?!\d))");
  static final customSchemeRegex = RegExp(
    r"(?<scheme>\w{1,3})(:\/)(?<path>\/[\w\W\d\D]{1,})",
    caseSensitive: false,
    multiLine: true,
  );
  static final jpegRegex = RegExp(r"\.jp(e)?g$", caseSensitive: false);
  static final videoRegex = RegExp(
    r"\.(flv|webm|mkv|vob|ogv|ogg|drc|mp4|drc|avi|mov|qt|mts|ts|m2ts|wmv|amv|m4p|m4v|mpg|mpeg|mp2|mpe|mpv|flv|m4v|svi|3gp|3g2|f4v|f4p|f4a|f4b)$",
    caseSensitive: false,
  );
  static final cvvRegex = RegExp(r"^\d{3}(\d)?$");
  static final visaRegex = RegExp(r"^4[0-9]{12}(?:[0-9]{3})?$");
  static final masterRegex = RegExp(
    r"(^(?:5[1-5][0-9]{2}|222[1-9]|22[3-9][0-9]|2[3-6][0-9]{2}|27[01][0-9]|2720)[0-9]{12}$)|(^(?:5[13]99|55[35][19]|514[36])(?:11|4[10]|23|83|88)(?:[0-9]{10})$)",
  );
  static final amexRegex = RegExp(r"^3[47][0-9]{13}$");
  static final jcbRegex = RegExp(r"^(?:2131|1800|35\d{3})\d{11}$");
  static final maestroRegex = RegExp(
    r"^(5899|5018|5020|5038|6304|6703|6708|6759|676[1-3])[06][19](?:[0-9]{10})$",
  );
  static final verveRegex = RegExp(r"^(?:50[067][180]|6500)(?:[0-9]{15})$");
  static final unionpayRegex = RegExp(r"^(62[0-9]{14,17})$");
  static final visaPrefixRegex = RegExp(r"^4");
  static final masterPrefixRegex = RegExp(
    r"(^(?:5[1-5][0-9]{2}|222[1-9]|22[3-9][0-9]|2[3-6][0-9]{2}|27[01][0-9]|2720))|(^(?:5[13]99|55[35][19]|514[36])(?:11|4[10]|23|83|88))",
  );
  static final startsWithDigit = RegExp(r"^\d");
  static final amexPrefixRegex = RegExp(r"^3[47]");
  static final jcbPrefixRegex = RegExp(r"^(?:2131|1800|35\d{3})");
  static final maestroPrefixRegex = RegExp(
    r"^5899|5018|5020|5038|6304|6703|6708|6759|676[1-3]",
    multiLine: true,
  );
  static final vervePrefixRegex = RegExp(r"^(50[067][180])|(6500)");
  static final unionpayPrefixRegex = RegExp(r"^62");
  static final visaNumRegex = RegExp(r"^(\d{8}|([A-Z]{1,2}\d{5,7}))$");
  static final usPassportRegex = RegExp(r"^[A-Z]\d{8,9}");
  static final ngPassportRegex = RegExp(r"^[A-Z]\d{8}");
  static final bvnRegex = RegExp(r"^\d{11}$");
  static final nubanRegex = RegExp(r"^\d{10}$");
  static final audioFileRegex = RegExp(
    r"^.+(\.(mp4|mp3|aac|flac|aiff|wav|m4a))$",
    caseSensitive: false,
  );
  static final videoFileRegex = RegExp(
    r"^.+(\.(mp4|mov|avi|wmv|flv|webm|mkv|mpg|mpeg|m2v|vob|qt))$",
    caseSensitive: false,
  );
  static final audioMp4Regex = RegExp(r"^.+(\.(mp4))$", caseSensitive: false);
  static final audioMp3Regex = RegExp(r"^.+(\.(mp3))$", caseSensitive: false);
  static final audioM4aRegex = RegExp(r"^.+(\.(m4a))$", caseSensitive: false);
  static final audioAacRegex = RegExp(r"^.+(\.(aac))$", caseSensitive: false);
  static final audioFlacRegex = RegExp(r"^.+(\.(flac))$", caseSensitive: false);
  static final audioAiffRegex = RegExp(r"^.+(\.(aiff))$", caseSensitive: false);
  static final audioWavRegex = RegExp(r"^.+(\.(wav))$", caseSensitive: false);
  static final audioUrlRegex = RegExp(
    r"^https?:\/\/(.+\/)+.+(\.(mp4|mp3|aac|flac|aiff|wav|m4a))$",
    caseSensitive: false,
  );
  static final youtubeRegex = RegExp(
    r"^((?:https?:)?\/\/)?((?:www|m)\.)?((?:youtube\.com|youtu.be))(\/(?:[\w\-]+\?v=|embed\/|v\/)?)([\w\-]+)(\S+)?$",
    multiLine: true,
  );
  static final base64IndicatorRegex = RegExp(r'[g-zG-Z+/=_-]');
  static final base64Regex = RegExp(r'^[A-Za-z0-9+/_-]+={0,2}$');

  /// A gateway ciphertext: one hex or base64 token, or an `<iv>:<ciphertext>`
  /// pair. An AES-GCM payload carries at least a 12-byte IV and a 16-byte tag,
  /// so anything shorter than 32 characters is plain text.
  static final ciphertext = RegExp(
    r'^(?=.{32,}$)[A-Za-z0-9+/_-]+={0,2}(:[A-Za-z0-9+/_-]+={0,2})?$',
  );
  static final sixDigits = RegExp(r'^\d{6}$');
  static final controlCharacters = RegExp(r'[\u0000-\u001F\u007F]');

  /// A name: at least one character, of any kind.
  ///
  /// Names carry accents, Yoruba and Igbo marks, Hausa hooked letters and the
  /// curly apostrophe iOS types, so only an empty name is refused.
  static final name = RegExp(r'^.+$', dotAll: true);

  /// Punctuation a name cannot start or end with.
  ///
  /// A name may end with a dot, as a middle initial (`A.`) or a suffix
  /// (`Jr.`) does, but not start with one.
  static final nameBoundary = RegExp(r"^[ .'-]|[ '-]$");
  static final containsLetter = RegExp(r'[A-Za-z]');

  /// The characters a transfer narration may hold: ASCII letters, digits, the
  /// space and common punctuation.
  ///
  /// Leaving out `<` and `>` removes markup, and leaving out `"`, `;`, the
  /// backtick and the backslash removes the usual quoting and escape
  /// characters, since a narration travels on to systems that may not treat
  /// it as plain text.
  static const _narrationCharacters = r"A-Za-z0-9 .,'\-/#&():?!";

  /// One character a narration may hold. See [narration].
  static final narrationCharacter = RegExp('[$_narrationCharacters]');

  /// A narration made only of [narrationCharacter]s.
  static final narration = RegExp('^[$_narrationCharacters]+\$');
  static final address = RegExp(r"^[A-Za-z0-9 #&(),./'-]+$");
  static final label = RegExp(r"^[A-Za-z0-9 &(),./'-]+$");
  static final identifier = RegExp(r'^[A-Za-z0-9/-]+$');
  static final taxId = RegExp(r'^[A-Za-z0-9-]+$');
  static final visibleAscii = RegExp(r'^[\x20-\x7E]+$');
  static final emailLocalPart = RegExp(r'^[A-Za-z0-9._+\-]+$');
  static final emailDomain = RegExp(r'^[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');
  static final emailDomainLabel = RegExp(r'^[A-Za-z0-9-]+$');
  static final postalCode = RegExp(r'^\d{6}$');

  /// A Nigerian postcode with its separators removed and its letters
  /// uppercased: either a legacy six-digit code (`100001`) or a NIPOST
  /// National Digital Alphanumeric Postcode (`EK01A03FK01`).
  ///
  /// A digital code is 11 characters in five groups: state (2 letters), LGA
  /// (2 digits), district (3 letters or digits), area (2 letters) and
  /// building (2 digits). The numeric groups are zero-filled and never `00`.
  /// Named groups: `legacy`, or `state`, `lga`, `district`, `area` and
  /// `building`. Use [postcodeSeparators] to strip a code before matching.
  static final nigerianPostcode = RegExp(
    r'^(?:(?<legacy>\d{6})|(?<state>[A-Z]{2})(?<lga>0[1-9]|[1-9]\d)(?<district>[A-Z0-9]{3})(?<area>[A-Z]{2})(?<building>0[1-9]|[1-9]\d))$',
  );

  /// The spaces and hyphens a postcode may be written with
  /// (`EK 01 A03 FK 01`, `EK-01-A03-FK-01`).
  static final postcodeSeparators = RegExp(r'[\s-]');

  static String getMatchGroupValue({
    required RegExp pattern,
    required String input,
    required String group,
  }) {
    if (!pattern.hasMatch(input)) return "";
    final match = pattern.firstMatch(input);
    return match?.namedGroup(group) ?? "";
  }
}
