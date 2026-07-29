import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

import '../utils/app_toaster.dart';

class ConnectivityService extends GetxService {
  static ConnectivityService get to => Get.find();

  final Rx<bool> isOnline = true.obs;
  late final StreamSubscription<List<ConnectivityResult>> _sub;
  bool _wasOffline = false;

  Stream<bool> get statusStream => isOnline.stream;

  @override
  void onInit() {
    super.onInit();
    _sub = Connectivity().onConnectivityChanged.listen(_onChanged);
    Connectivity().checkConnectivity().then(_onChanged);
  }

  void _onChanged(List<ConnectivityResult> results) {
    final hasConnection =
        results.isNotEmpty && results.any((r) => r != ConnectivityResult.none);

    if (!hasConnection && isOnline.value) {
      isOnline.value = false;
      _wasOffline = true;
      AppToaster.showError(
        'No internet connection. Please check your network.',
        title: 'Connection Lost',
      );
    } else if (hasConnection && !isOnline.value) {
      isOnline.value = true;
      if (_wasOffline) {
        AppToaster.showSuccess(
          'Internet connection restored.',
          title: 'Back Online',
        );
        _wasOffline = false;
      }
    } else {
      isOnline.value = hasConnection;
      _wasOffline = !hasConnection;
    }
  }

  @override
  void onClose() {
    _sub.cancel();
    super.onClose();
  }
}
