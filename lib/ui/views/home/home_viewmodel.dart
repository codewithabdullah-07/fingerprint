import 'package:stacked/stacked.dart';
import 'package:local_auth/local_auth.dart';

class HomeViewModel extends BaseViewModel {
  final LocalAuthentication auth = LocalAuthentication();

  bool isAuthenticated = false;
  String status = "Press Authenticate";

  Future<void> authenticate() async {
    print("Authenticate button pressed");

    try {
      // Check if device supports biometrics
      final bool canCheck = await auth.canCheckBiometrics;
      final bool isSupported = await auth.isDeviceSupported();
      print("canCheckBiometrics: $canCheck, isDeviceSupported: $isSupported");

      if (!canCheck || !isSupported) {
        status = "Biometric not available on this device";
        notifyListeners();
        return;
      }

      // Authenticate
      final bool didAuthenticate = await auth.authenticate(
        localizedReason: 'Please authenticate to access',
        biometricOnly: true,
      );
      print("didAuthenticate: $didAuthenticate");

      if (didAuthenticate) {
        isAuthenticated = true;
        status = "Authentication Success ✅";
      } else {
        isAuthenticated = false;
        status = "Authentication Failed ❌";
      }
      notifyListeners();
    } catch (e) {
      isAuthenticated = false;
      status = "Error: $e";
      print("Authentication Error: $e");
      notifyListeners();
    }
  }
}