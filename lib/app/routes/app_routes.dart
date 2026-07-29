abstract class AppRoutes {
  AppRoutes._();

  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const home = '/home';
  static const profile = '/profile';
  static const settings = '/settings';
  static const accountInformation = '/account-information';
  static const privacyPolicy = '/privacy-policy';
  static const termsConditions = '/terms-conditions';
  static const notifications = '/notifications';

  // Machine allocation
  static const bulkAllocation = '/machine-allocation/bulk';
  static const filterAllocation = '/machine-allocation/filter';
  static const scannerAllocation = '/machine-allocation/scanner';
  static const searchResultsAllocation = '/machine-allocation/search-results';

  // Machine info
  static const machineDetail = '/machine-info/detail';

  // Machine tracking
  static const allocationHistory = '/allocation-history';
  static const trackingResults = '/machine-tracking/results';
}
