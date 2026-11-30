import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gt_mobile_foundation/foundation.dart';

void main() {
  group('AppNarrationFormatter', () {
    final formatter = AppNarrationFormatter();

    /// [text] with the cursor at its end.
    TextEditingValue valueOf(String text) {
      final selection = TextSelection.collapsed(offset: text.length);
      return TextEditingValue(text: text, selection: selection);
    }

    /// What the field holds after [typed] replaces [before].
    TextEditingValue edit(String before, String typed) {
      return formatter.formatEditUpdate(valueOf(before), valueOf(typed));
    }

    test('keeps every allowed character', () {
      const allowed = "Rent 2025: Ade's flat #4/B & co. (paid)? Yes, done-ish!";

      expect(edit('', allowed).text, allowed);
    });

    test('ignores a typed character outside the rule', () {
      final result = edit('Rent', 'Rent<');

      expect(result.text, 'Rent');
      expect(result.selection, const TextSelection.collapsed(offset: 4));
    });

    test('keeps the allowed characters of a paste', () {
      const pasted = "Rent – #45, Ọlá's flat <b>";

      expect(edit('', pasted).text, "Rent  #45, l's flat b");
    });

    test('strips markup from the VAPT payload', () {
      const payload = '<script>alert(0)</script>';

      expect(edit('', payload).text, 'scriptalert(0)/script');
    });

    const dropped = {
      'angle brackets': '<>',
      'quoting and escapes': '"`\\;',
      'brackets and braces': '{}[]',
      'operators': '|=+*~^',
      'money and percent signs': r'$%',
      'the at sign': '@',
      'a tab and line breaks': '\t\n\r',
      'a control character': '\u0000',
      'accented letters': 'éọụɗ',
      'an en dash': '–',
      'the curly apostrophe': '’',
      'an emoji': '😀',
    };

    dropped.forEach((label, characters) {
      test('drops $label', () {
        expect(edit('a', 'a${characters}b').text, 'ab');
      });
    });

    test('limits the length when paired with maxLength', () {
      const limit = AppNarrationFormatter.maxLength;
      final limiter = LengthLimitingTextInputFormatter(limit);
      final long = 'a' * 60;
      final filtered = formatter.formatEditUpdate(valueOf(''), valueOf(long));
      final limited = limiter.formatEditUpdate(valueOf(''), filtered);

      expect(limited.text.length, 50);
    });
  });

  group('AppRegex.narration', () {
    test('matches allowed text', () {
      expect(AppRegex.narration.hasMatch('School fees, term 2'), isTrue);
    });

    test('does not match empty text', () {
      expect(AppRegex.narration.hasMatch(''), isFalse);
    });

    test('does not match a trailing line break', () {
      expect(AppRegex.narration.hasMatch('Rent\n'), isFalse);
    });
  });
}
