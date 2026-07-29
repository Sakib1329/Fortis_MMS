import 'package:get/get.dart';

import '../../data/datasources/remote/auth_remote_datasource.dart';
import '../../data/datasources/remote/machine_allocation_remote_datasource.dart';
import '../../data/datasources/remote/machine_info_remote_datasource.dart';
import '../../data/repositories/auth/auth_repository_impl.dart';
import '../../data/repositories/machine_allocation/machine_allocation_repository_impl.dart';
import '../../data/repositories/machine_info/machine_info_repository_impl.dart';
import '../../domain/repositories/i_auth_repository.dart';
import '../../domain/repositories/i_machine_allocation_repository.dart';
import '../../domain/repositories/i_machine_info_repository.dart';
import '../network/network_info.dart';

/// Registers feature-layer dependencies in bindings (boilerplate pattern).
class FeatureDependencies {
  FeatureDependencies._();

  static void registerAuth() {
    if (!Get.isRegistered<AuthRemoteDatasource>()) {
      Get.lazyPut<AuthRemoteDatasource>(
        () => AuthRemoteDatasourceImpl(Get.find()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<IAuthRepository>()) {
      Get.lazyPut<IAuthRepository>(
        () => AuthRepositoryImpl(
          remoteDatasource: Get.find(),
          networkInfo: Get.find(),
        ),
        fenix: true,
      );
    }
  }

  static void registerMachineInfo() {
    if (!Get.isRegistered<MachineInfoRemoteDatasource>()) {
      Get.lazyPut<MachineInfoRemoteDatasource>(
        () => MachineInfoRemoteDatasourceImpl(Get.find()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<IMachineInfoRepository>()) {
      Get.lazyPut<IMachineInfoRepository>(
        () => MachineInfoRepositoryImpl(
          remoteDatasource: Get.find(),
          networkInfo: Get.find(),
        ),
        fenix: true,
      );
    }
  }

  static void registerMachineAllocation() {
    if (!Get.isRegistered<MachineAllocationRemoteDatasource>()) {
      Get.lazyPut<MachineAllocationRemoteDatasource>(
        () => MachineAllocationRemoteDatasourceImpl(Get.find()),
        fenix: true,
      );
    }
    if (!Get.isRegistered<IMachineAllocationRepository>()) {
      Get.lazyPut<IMachineAllocationRepository>(
        () => MachineAllocationRepositoryImpl(Get.find(), Get.find()),
        fenix: true,
      );
    }
  }

  static void ensureNetworkInfo() {
    if (!Get.isRegistered<NetworkInfo>()) {
      Get.put<NetworkInfo>(NetworkInfo(), permanent: true);
    }
  }
}
