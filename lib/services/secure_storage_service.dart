import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive/hive.dart';

class SecureStorageService {
  static const _secureStorage = FlutterSecureStorage();
  static const _encryptionKeyId = 'hive_encryption_key';

  static Future<List<int>> getEncryptionKey() async {
    final containsEncryptionKey = await _secureStorage.containsKey(key: _encryptionKeyId);

    if (!containsEncryptionKey) {
      final key = Hive.generateSecureKey();
      await _secureStorage.write(
        key: _encryptionKeyId,
        value: base64UrlEncode(key),
      );
    }

    final encryptionKey = await _secureStorage.read(key: _encryptionKeyId);
    return base64Url.decode(encryptionKey!);
  }
}