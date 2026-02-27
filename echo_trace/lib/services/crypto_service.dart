import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:pointycastle/export.dart';
import 'package:crypto/crypto.dart';

class CryptoService {
  static const int keyStrength = 2048;

  /// Generates a new RSA key pair in a background isolate.
  static Future<AsymmetricKeyPair<PublicKey, PrivateKey>> generateKeyPairAsync() async {
    return await compute((_) => generateKeyPair(), null);
  }

  /// Generates a new RSA key pair locally (synchronous).
  static AsymmetricKeyPair<PublicKey, PrivateKey> generateKeyPair() {
    final keyParams = RSAKeyGeneratorParameters(BigInt.parse('65537'), keyStrength, 64);
    final secureRandom = FortunaRandom();
    
    final seed = Uint8List.fromList(
      List.generate(32, (index) => Random.secure().nextInt(256)),
    );
    secureRandom.seed(KeyParameter(seed));

    final rngParams = ParametersWithRandom(keyParams, secureRandom);
    final generator = RSAKeyGenerator();
    generator.init(rngParams);

    return generator.generateKeyPair();
  }

  /// Derives a unique ID from the public key (using SHA-256).
  static String deriveUniqueId(RSAPublicKey publicKey) {
    final data = publicKey.modulus.toString() + publicKey.exponent.toString();
    final bytes = utf8.encode(data);
    final digest = sha256.convert(bytes);
    return digest.toString().substring(0, 16).toUpperCase();
  }
}
