import 'package:get/get.dart';

import '../features/forgot_password/bindings/forgot_password_binding.dart';
import '../features/forgot_password/views/forgot_password_view.dart';
import '../features/login/bindings/login_binding.dart';
import '../features/login/views/login_view.dart';
import '../features/machine_allocation/bindings/filter_allocation_binding.dart';
import '../features/machine_allocation/bindings/machine_allocation_binding.dart';
import '../features/machine_allocation/bindings/machine_search_results_binding.dart';
import '../features/machine_allocation/bindings/scanner_allocation_binding.dart';
import '../features/machine_allocation/views/bulk_allocation_view.dart';
import '../features/machine_allocation/views/filter_view.dart';
import '../features/machine_allocation/views/machine_search_results_view.dart';
import '../features/machine_allocation/views/scanner_view.dart';
import '../features/machine_info/bindings/machine_detail_binding.dart';
import '../features/machine_info/views/machine_detail_view.dart';
import '../features/main/bindings/main_binding.dart';
import '../features/main/views/main_view.dart';
import '../features/onboarding/bindings/onboarding_binding.dart';
import '../features/onboarding/views/onboarding_view.dart';
import '../features/profile/bindings/profile_binding.dart';
import '../features/profile/views/profile_view.dart';
import '../features/register/bindings/register_binding.dart';
import '../features/register/views/register_view.dart';
import '../features/settings/bindings/account_information_binding.dart';
import '../features/settings/views/account_information_view.dart';
import '../features/settings/views/privacy_policy_view.dart';
import '../features/settings/views/terms_conditions_view.dart';
import '../features/allocation_history/bindings/allocation_history_binding.dart';
import '../features/allocation_history/views/allocation_history_view.dart';
import '../features/machine_tracking/bindings/machine_tracking_binding.dart';
import '../features/machine_tracking/views/machine_tracking_results_view.dart';
import 'app_routes.dart';
import 'middleware/auth_middleware.dart';

abstract class AppPages {
  AppPages._();

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const MainView(),
      binding: MainBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.bulkAllocation,
      page: () => const BulkAllocationView(),
      binding: MachineAllocationBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.filterAllocation,
      page: () => const FilterView(),
      binding: FilterAllocationBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.scannerAllocation,
      page: () => const ScannerView(),
      binding: ScannerAllocationBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.searchResultsAllocation,
      page: () => const MachineSearchResultsView(),
      binding: MachineSearchResultsBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.machineDetail,
      page: () => const MachineDetailView(),
      binding: MachineDetailBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.accountInformation,
      page: () => const AccountInformationView(),
      binding: AccountInformationBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.privacyPolicy,
      page: () => const PrivacyPolicyView(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.termsConditions,
      page: () => const TermsConditionsView(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.allocationHistory,
      page: () => const AllocationHistoryView(),
      binding: AllocationHistoryBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.trackingResults,
      page: () => const MachineTrackingResultsView(),
      binding: MachineTrackingBinding(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}
