import 'dart:convert';

import 'package:smart_form_deployment/app/services/identity_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pointycastle/api.dart' as crypto;

void main() {
  group('TokenPayload', () {
    test('should create a TokenPayload instance from JSON', () {
      String encryptAES(String plaintext) {
        final plaintextBytes = Uint8List.fromList(utf8.encode(plaintext));
        const secretKey = 'v973S^3EWd#&ZVz*UgA8xzB*CDF7kPA2';
        final key = Uint8List.fromList(
            utf8.encode(secretKey.padRight(32, ' '))); // Ensure key is 32 bytes
        final iv = Uint8List(
            16); // Use a random IV in production, this is just a placeholder

        final cipher = crypto.PaddedBlockCipher("AES/CBC/PKCS7");
        final keyParam = crypto.KeyParameter(key);
        final ivParam = crypto.ParametersWithIV(keyParam, iv);

        cipher.init(true, ivParam);

        final encryptedBytes = cipher.process(plaintextBytes);
        return base64.encode(encryptedBytes);
      }

      const fakeToken =
          'eyJhbGciOiJSUzI1NiIsImtpZCI6IjI1QzMxNTQ5RTJERTI0RkFBRjQ4RUFFQzc5NTQwRjFBNzFCOTY2RjkiLCJ0eXAiOiJKV1QiLCJ4NXQiOiJKY01WU2VMZUpQcXZTT3JzZVZRUEduRzVadmsifQ.eyJuYmYiOjE3MjU4Njg2NTIsImV4cCI6MTcyNTg2OTI1MiwiaXNzIjoiaHR0cHM6Ly9zdGFnaW5nLWlkZW50aXR5c2VydmljZS5qb2Jsb2dpYy5jb20iLCJhdWQiOiJodHRwczovL3N0YWdpbmctaWRlbnRpdHlzZXJ2aWNlLmpvYmxvZ2ljLmNvbS9yZXNvdXJjZXMiLCJjbGllbnRfaWQiOiJhcHBfZGlyZWN0X3NhbGUiLCJzdWIiOiIxYjNkMjNlZi1mMjRlLTQyY2UtOTQzYy0xMzY5NjU1OWZkMzkiLCJhdXRoX3RpbWUiOjE3MjU4Njg2NDksImlkcCI6ImxvY2FsIiwibmFtZSI6Ikh1Z28gU3RhZ2luZyIsImpsX2FwcGxpY2F0aW9ucyI6WyJqbF93ZWIiLCJqbF9tb2JpbGUiXSwiZW1haWwiOiJodXlwK3N0YWdpbmdAam9ibG9naWMuY29tIiwic2NvcGUiOlsib3BlbmlkIiwicHJvZmlsZSIsImVtYWlsIiwib2ZmbGluZV9hY2Nlc3MiXSwiYW1yIjpbInB3ZCJdfQ.Ijh9hYWVfvPIVpdEInZXhTJxzZ7i-gDpitPhdBDi1Tl1CA6efTsJkG0JMIOTFIsPfG5MDfFyUe-JXiLqjz9o38L8WV_Ba3wMVwGpw7ijp8BHmpebxKqF5WwUYeYl9HOrWtMtu1lJ3F-IBHYeQCDYbZ8uIXhlOEUXOI9x5haQEWENigjY2D3j3wI9My39VHRq-DbxGjDKoAi6V1sVvJiOT_W-etOLnFSE0ZRJEImPvquTlT4RoUd0bTxvl5u1M5-_EtCyOIwb2ZCN2UVqb_uRPj4PsipI02BWhYl9MTZKDE67miYos2XtPEHKlWELS3f26kV5Hai71Wl9AK0CaECbUA';

      final identityService = IdentityService.instance;
      final payload = identityService.parseJwt(fakeToken);

      final encrypted = encryptAES(fakeToken);
      if (kDebugMode) {
        print("${encrypted} encrypted Token");
      }

      final json = {
        "nbf": 1725868652,
        "exp": 1725869252,
        "iss": "https://staging-identityservice.joblogic.com",
        "aud": "https://staging-identityservice.joblogic.com/resources",
        "client_id": "app_direct_sale",
        "sub": "1b3d23ef-f24e-42ce-943c-13696559fd39",
        "auth_time": 1725868649,
        "idp": "local",
        "name": "Hugo Staging",
        "jl_applications": ["jl_web", "jl_mobile"],
        "email": "huyp+staging@joblogic.com",
        "scope": ["openid", "profile", "email", "offline_access"],
        "amr": ["pwd"]
      };

      // Create TokenPayload from JSON
      final expectedPayload = TokenPayload.fromJson(json);

      // Verify the results
      expect(payload.nbf, expectedPayload.nbf);
      expect(payload.exp, expectedPayload.exp);
      expect(payload.iss, expectedPayload.iss);
      // expect(payload.aud, expectedPayload.aud);
      expect(payload.clientId, expectedPayload.clientId);
      expect(payload.sub, expectedPayload.sub);
      expect(payload.authTime, expectedPayload.authTime);
      expect(payload.idp, expectedPayload.idp);
      expect(payload.name, expectedPayload.name);
      expect(payload.email, expectedPayload.email);
      expect(payload.jlApplications, expectedPayload.jlApplications);
      expect(payload.scope, expectedPayload.scope);
      expect(payload.amr, expectedPayload.amr);
    });
  });
}
