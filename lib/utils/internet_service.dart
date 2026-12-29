import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

/// Created By Nawab Singh Koli
class InternetService {
  /// Check if device has actual internet access
  static Future<bool> isInternetAvailable() async {
    // Step 1: Check if connected to a network (WiFi/Mobile)
    var connectivity = await Connectivity().checkConnectivity();
    if(connectivity == ConnectivityResult.none) {
      return false; // No network
    }

    // Step 2: Verify real internet using DNS lookup
    bool hasInternet = await InternetConnectionChecker().hasConnection;
    return hasInternet;
  }

  /// Listen to internet connectivity changes (real-time)
  static Stream<bool> get internetStatusStream async* {
    await for(var event in Connectivity().onConnectivityChanged) {
      yield await InternetConnectionChecker().hasConnection;
    }
  }
}
