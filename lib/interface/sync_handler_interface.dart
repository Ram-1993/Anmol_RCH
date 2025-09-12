abstract class SyncHandlerInterface {
  void onRequestSuccess(String endPoint, String responseData);
  void onRequestFailed(String endPoint, String message);
}
