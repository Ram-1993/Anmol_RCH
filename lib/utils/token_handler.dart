import 'package:anmol/utils/request_type.dart';



abstract class TokenHandler {
  void onTokenReceived(String token, RequestType requestId);
  void onTokenRequestFailed(String reason, RequestType requestId);
}
