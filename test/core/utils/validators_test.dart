import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/utils/validators.dart';

void main() {
  test('email', () {
    expect(Validators.email('lan@example.com'), isNull);
    expect(Validators.email('  lan@example.com '), isNull);
    expect(Validators.email('lan@'), isNotNull);
    expect(Validators.email(''), isNotNull);
  });

  test('password mirrors backend rule (8-128, letter + digit)', () {
    expect(Validators.password('travel2026'), isNull);
    expect(Validators.password('short1'), isNotNull);
    expect(Validators.password('onlyletters'), isNotNull);
    expect(Validators.password('12345678'), isNotNull);
  });

  test('display name and code', () {
    expect(Validators.displayName('A'), isNotNull);
    expect(Validators.displayName('Lan'), isNull);
    expect(Validators.code('123456'), isNull);
    expect(Validators.code('12345'), isNotNull);
    expect(Validators.code('abcdef'), isNotNull);
  });
}
