import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../storage/storage_service.dart';
import '../utils/debouncer.dart';
import '../../domain/entities/machine_entity.dart';
import '../../domain/usecases/machine_info/get_machine_info_usecase.dart';
import 'base_controller.dart';

/// Shared paginated machine list logic for Home and Machine Info tabs.
abstract class BaseMachineListController extends BaseController {
  BaseMachineListController(this._useCase, {required this.storedProcedureName});

  final GetMachineInfoUseCase _useCase;
  final String storedProcedureName;

  late final String _userID;

  int pageNo = 1;
  final int pageSize = 10;
  final RxList<MachineEntity> machines = <MachineEntity>[].obs;
  final RxBool hasMore = true.obs;
  final RxBool isInitialLoading = true.obs;
  final RxBool isPaginating = false.obs;

  final searchController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final RxMap<String, String> selectedFilters = <String, String>{}.obs;
  final RxMap<String, List<MachineFilterOption>> filterOptions =
      <String, List<MachineFilterOption>>{}.obs;

  final ScrollController scrollController = ScrollController();
  final Debouncer _debouncer = Debouncer(delay: const Duration(milliseconds: 400));

  @override
  void onInit() {
    super.onInit();
    _userID =
        Get.find<StorageService>().getUser()?['userId']?.toString() ?? '';
    scrollController.addListener(_onScroll);
    fetchMachines(isRefresh: true);
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      if (!isPaginating.value && hasMore.value && !isLoading.value) {
        loadMore();
      }
    }
  }

  void onSearchChanged(String query) {
    searchQuery.value = query;
    _debouncer.call(() => fetchMachines(isRefresh: true));
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    fetchMachines(isRefresh: true);
  }

  void applyFilter(String key, String? value) {
    if (value == null || value.isEmpty) {
      selectedFilters.remove(key);
    } else {
      selectedFilters[key] = value;
    }
    fetchMachines(isRefresh: true);
  }

  void clearFilters() {
    selectedFilters.clear();
    searchController.clear();
    searchQuery.value = '';
    fetchMachines(isRefresh: true);
  }

  Future<void> fetchMachines({bool isRefresh = false}) async {
    if (isRefresh) {
      pageNo = 1;
      hasMore.value = true;
      if (machines.isEmpty) {
        isInitialLoading.value = true;
      }
    } else {
      isPaginating.value = true;
    }

    await runAsync(() async {
      final params = _buildSearchParams();
      final response = await _useCase.execute(
        pageNo: pageNo,
        pageSize: pageSize,
        userID: _userID,
        searchField: params.searchField,
        searchVal: params.searchVal,
        spName: storedProcedureName,
        cancelToken: cancelToken,
      );

      if (isRefresh) {
        machines.assignAll(response.machines);
        if (filterOptions.isEmpty) {
          filterOptions.assignAll(response.filterOptions);
        }
      } else {
        machines.addAll(response.machines);
      }

      if (response.machines.isEmpty || response.machines.length < pageSize) {
        hasMore.value = false;
      } else {
        pageNo++;
      }
      return response;
    }, showLoading: false);

    isInitialLoading.value = false;
    isPaginating.value = false;
  }

  ({String searchField, String searchVal}) _buildSearchParams() {
    final fields = <String>['IsActive'];
    final vals = <String>['true'];

    final query = searchController.text.trim();
    if (query.isNotEmpty) {
      fields.add('MachineName');
      vals.add(query);
    }

    selectedFilters.forEach((key, value) {
      var searchKey = key.replaceAll('ID', 'Name');
      if (key == 'CompanyMasterID') {
        searchKey = 'CompanyName';
      }

      var searchValue = value;
      final options = filterOptions[key];
      if (options != null) {
        try {
          final option = options.firstWhere((o) => o.id.toString() == value);
          searchValue = option.name;
        } catch (_) {}
      }

      fields.add(searchKey);
      vals.add(searchValue);
    });

    return (searchField: fields.join(','), searchVal: vals.join(','));
  }

  void loadMore() => fetchMachines();

  @override
  void onClose() {
    _debouncer.dispose();
    scrollController.dispose();
    searchController.dispose();
    super.onClose();
  }
}
