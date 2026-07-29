import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_colors.dart';

/// Wraps the root navigator child inside GetMaterialApp's [builder].
/// Shows a slide-down banner while offline, fires "Back online" snackbar
/// once connectivity is restored.
class NetworkStatusWidget extends StatefulWidget {
  const NetworkStatusWidget({super.key, required this.child});

  final Widget child;

  @override
  State<NetworkStatusWidget> createState() =>
      _NetworkStatusWidgetState();
}

class _NetworkStatusWidgetState extends State<NetworkStatusWidget>
    with SingleTickerProviderStateMixin {
  bool _isOffline = false;
  bool _hasFiredFirstCheck = false;

  late final AnimationController _animCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  );
  late final Animation<Offset> _slideAnim = Tween<Offset>(
    begin: const Offset(0, -1),
    end: Offset.zero,
  ).animate(
    CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut),
  );

  late final StreamSubscription<List<ConnectivityResult>> _sub;

  @override
  void initState() {
    super.initState();
    _sub = Connectivity()
        .onConnectivityChanged
        .listen(_onConnectivityChanged);
    Connectivity().checkConnectivity().then((results) {
      _hasFiredFirstCheck = true;
      _updateStatus(_isDisconnected(results), notify: false);
    });
  }

  @override
  void dispose() {
    _sub.cancel();
    _animCtrl.dispose();
    super.dispose();
  }

  bool _isDisconnected(List<ConnectivityResult> results) =>
      results.isEmpty ||
      results.every((r) => r == ConnectivityResult.none);

  void _onConnectivityChanged(List<ConnectivityResult> results) {
    _updateStatus(
      _isDisconnected(results),
      notify: _hasFiredFirstCheck,
    );
    _hasFiredFirstCheck = true;
  }

  void _updateStatus(bool offline, {bool notify = true}) {
    if (offline == _isOffline) return;
    setState(() => _isOffline = offline);

    if (offline) {
      _animCtrl.forward();
    } else {
      _animCtrl.reverse();
      if (notify) _showBackOnlineSnackbar();
    }
  }

  void _showBackOnlineSnackbar() {
    if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();
    Get.snackbar(
      '✅ Back Online',
      'Your connection has been restored.',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.success,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      borderRadius: 10,
      duration: const Duration(seconds: 3),
      animationDuration: const Duration(milliseconds: 300),
      isDismissible: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        SlideTransition(
          position: _slideAnim,
          child: SafeArea(
            bottom: false,
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: double.infinity,
                color: AppColors.error,
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 16,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.wifi_off_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'No internet connection',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
