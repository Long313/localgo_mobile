import '../../l10n/l10n.dart';

/// Client-side form validators. They mirror backend DTO rules for fast
/// feedback only — the backend is the source of truth.
abstract final class Validators {
  static final _email = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  static final _password = RegExp(r'^(?=.*[A-Za-z])(?=.*\d).{8,128}$');
  static final _code = RegExp(r'^\d{6}$');

  static String? email(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return l10n.valEmailRequired;
    if (value.length > 254 || !_email.hasMatch(value)) {
      return l10n.valEmailInvalid;
    }
    return null;
  }

  static String? password(String? v) {
    if (v == null || v.isEmpty) return l10n.valPasswordRequired;
    if (!_password.hasMatch(v)) {
      return l10n.valPasswordRule;
    }
    return null;
  }

  static String? required(String? v, [String? label]) =>
      (v == null || v.trim().isEmpty)
      ? l10n.valRequired(label ?? l10n.valThisField)
      : null;

  static String? displayName(String? v) {
    final value = v?.trim() ?? '';
    if (value.length < 2) return l10n.valNameMin;
    if (value.length > 60) return l10n.valNameMax;
    return null;
  }

  static String? code(String? v) =>
      _code.hasMatch(v?.trim() ?? '') ? null : l10n.valCodeSixDigits;
}

/// Lower-case, accent-free form for client-side matching ("Đà Nẵng" → "da nang"),
/// consistent with the backend's normalizeSearchText.
String foldAccents(String input) {
  const from =
      'àáạảãâầấậẩẫăằắặẳẵèéẹẻẽêềếệểễìíịỉĩòóọỏõôồốộổỗơờớợởỡùúụủũưừứựửữỳýỵỷỹđ';
  const to =
      'aaaaaaaaaaaaaaaaaeeeeeeeeeeeiiiiiooooooooooooooooouuuuuuuuuuuyyyyyd';
  final lower = input.toLowerCase();
  final out = StringBuffer();
  for (final ch in lower.split('')) {
    final i = from.indexOf(ch);
    out.write(i >= 0 ? to[i] : ch);
  }
  return out.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
}
