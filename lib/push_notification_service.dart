import 'dart:async';
import 'package:googleapis_auth/auth_io.dart';

class PushNotificationService {
  static Future<String> getAccessToken() async {
    final serviceAccountJson =
    {
      "type": "service_account",
      "project_id": "hanon-notification-82381",
      "private_key_id": "204957c45020a0ce20381324a5d19f8860583369",
      "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDB4I6fml6nu6Rj\nNcyt31R4NlRb2i9ht0e4z14SPhbwT+HTmKkMGEzFhOAV+w4UztvzEefJ3BOcwFUA\nElQ0bIV6btqU8TA9NZtPcTPyewSztMO3WToekDYSMKdaZEbkCuspKTy/81cAcgZO\nSfaO2SXTSoqlqYxrzjttG+OpmV1VMwBKbqdbWfdWsH1sd1KVplncCI/aSLuNDhkI\nhwZMI6f+iIJ5TNNP0AfRXJgp4431n3hicFUy/PJpkCbQrI5x7KEr24XVURYN5Sh/\nXEMPALjSCgB+uQNSj615cwLHOn2vBE29WDwIrHkHmOXMbNADJSm35/BubtJnOcuV\nugx9+yi7AgMBAAECggEAP4d41L291JK9HDFN34+12ypaXDrTmd535ww0VB/6Xkae\nxjpY8nin93VCBJHenFzoX+73GANAffXcJIjdBMymtGbMw0+BMh11xgNfNU6wTL6n\n/1WCoO86eJ1uyUTgoeseAb/cgz2WvbOfc1nzK/3l0iWz5vL264CJoogoArQZjEf2\nyRk6MDnKVehuWs4wQ9TpOIVdUtI9m9MMOx/JJBVTwmrldVJR+OIYgCLVSyLllv8i\nwTt33lPrQZI5CiyAdxtH9/n4DjHLPjZHccYEBA8qaodRQ9KgzEa66zDaaTosnKXW\n4jWsZspXynm3tSyUa8BDCY44GOaoyeWqDAo6vhLruQKBgQDsHZt+Sh0n4QiE8k+l\niH0UDiEhAQ169Bgfv3npA+MdINvvxw1rpAWVys6WT6IjW3Uiq2HDpbANSv8/Xqzu\n3J8G8hDPYXlcZ3KTQIifGl7oCC4cxUwsg7tHmi1DfBGlvlJp28xU2QBjh+ODSsp6\nw8hvgUg1AoOfGLFlvdwGMa6+NwKBgQDSNFW2ye1mJIB5R2zjNSEznrDHHsJMYu2C\nYoaezb99RGyGGvN3Oa8I6rQjCmCwI0IeryB8AGL9QNUt6qSTiTHQZyOzjcW1JN+v\nxMaT5beKpmK9k3JW0KWzofpsmQgKDrriUZ6ci1iz5Kj5F3nCYPuWRjORCqK8wmLS\n8j6rX8sHnQKBgQC/HBPAO1Kv9YeEu+/VZsz+T5Vm9kgn7awc/kk5XikUaYU65V0q\nc78Fh/qAVQJCJgOARUFDLzd4+uvwKbxFNZMN9x2+DQJC1YQ6RXCPfrO0kPJp3ROT\nsCgEg3kBd0l9Yren8PzI7D9RUCrJGN8cUJ1KC1UbeuZ3/m+PjwWoicwLLwKBgBtI\nQ5+30aIiNrKG/LD4oliKzjLp4Rn89QqpMwPFfIcLrHIzaUoeKIOlwr+Rhz8VNG27\nGSI/ApoQIhsVi0rC0b5UxKN3USPTp1yu0386n3nVYpdsXbi61+barSAPNKXph4P8\nR/PVeivPD8dUrq7123GDpwm6MakCKcVrP4sKodVZAoGBAKpXyUUaBpq5Ka1uf97j\nqsfqV3563i/sV6TdJCqH3tc4RFTSn3NNDLF4CDBO2t1INbiEc/kK2eFhK1H3pB5W\nsx2kQ5MP4xuV0KUgHYoRKvOYOc6jIcc5Cf6y4P+UQmg+yZi8UgZ54Q5JOFsb2Mo0\neNZCAOhJj0EujKp+Cuwjto5g\n-----END PRIVATE KEY-----\n",
      "client_email": "firebase-adminsdk-fbsvc@hanon-notification-82381.iam.gserviceaccount.com",
      "client_id": "111792362706834081394",
      "auth_uri": "https://accounts.google.com/o/oauth2/auth",
      "token_uri": "https://oauth2.googleapis.com/token",
      "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
      "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-fbsvc%40hanon-notification-82381.iam.gserviceaccount.com",
      "universe_domain": "googleapis.com"
    };


    final credentials = ServiceAccountCredentials.fromJson(serviceAccountJson);

    final scopes = [
      'https://www.googleapis.com/auth/userinfo.email',
      'https://www.googleapis.com/auth/firebase.database',
      'https://www.googleapis.com/auth/firebase.messaging',
    ];

    final client = await clientViaServiceAccount(credentials, scopes);

    return client.credentials.accessToken.data;
  }
}
