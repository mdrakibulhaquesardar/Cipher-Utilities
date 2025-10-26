import 'package:cipher_utilities/src/pacakgeclass.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AES encryption and decryption', () {
    const text = 'This is a test message';
    const secretKey = 'my32lengthsupersecretnooneknows1';
    final encrypted = Cipher.encryptAES(text, secretKey);
    final decrypted = Cipher.decryptAES(encrypted, secretKey);
    expect(decrypted, equals(text));
  });
}
