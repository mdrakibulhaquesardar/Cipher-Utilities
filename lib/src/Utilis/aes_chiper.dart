import 'package:encrypt/encrypt.dart';
import 'dart:convert';

abstract class AESCipher {
  static String encryptAES(String text, String secretKey) {
    final key = Key.fromUtf8(secretKey);
    final iv = IV.fromSecureRandom(16);
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc));

    final encrypted = encrypter.encrypt(text, iv: iv);
    return iv.base64 + ':' + encrypted.base64;
  }

  static String decryptAES(String encryptedText, String secretKey) {
    final key = Key.fromUtf8(secretKey);
    final parts = encryptedText.split(':');
    final iv = IV.fromBase64(parts[0]);
    final encrypted = Encrypted.fromBase64(parts[1]);
    final encrypter = Encrypter(AES(key, mode: AESMode.cbc));

    final decrypted = encrypter.decrypt(encrypted, iv: iv);
    return decrypted;
  }
}
