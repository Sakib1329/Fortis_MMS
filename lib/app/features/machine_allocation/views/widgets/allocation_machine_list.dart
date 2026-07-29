import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../domain/entities/scanned_machine_allocation.dart';
import '../../controllers/machine_allocation_controller.dart';
import 'allocation_machine_card.dart';

class AllocationMachineList extends StatefulWidget {
  const AllocationMachineList({
    super.key,
    required this.controller,
    required this.onPickLocation,
    required this.onConfirmRemove,
  });

  final MachineAllocationController controller;
  final void Function(BuildContext context, ScannedMachineAllocation alloc)
      onPickLocation;
  final Future<void> Function(
    BuildContext context,
    ScannedMachineAllocation allocation,
  ) onConfirmRemove;

  static _AllocationMachineListState? _instance;

  static void scrollToMachine(int machineId) {
    _instance?._scrollToMachine(machineId);
  }

  @override
  State<AllocationMachineList> createState() => _AllocationMachineListState();
}

class _AllocationMachineListState extends State<AllocationMachineList> {
  final _scrollController = ScrollController();
  final _cardKeys = <int, GlobalKey>{};

  @override
  void initState() {
    super.initState();
    AllocationMachineList._instance = this;
  }

  @override
  void dispose() {
    if (AllocationMachineList._instance == this) {
      AllocationMachineList._instance = null;
    }
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToMachine(int machineId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final key = _cardKeys[machineId];
      final targetContext = key?.currentContext;
      if (targetContext == null) return;
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        alignment: 0.08,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final allocations = widget.controller.scannedAllocations;

      return ListView.separated(
        controller: _scrollController,
        padding: EdgeInsets.only(
          left: 16.w,
          right: 16.w,
          top: 16.h,
          bottom: 100.h,
        ),
        physics: const BouncingScrollPhysics(),
        itemCount: allocations.length,
        separatorBuilder: (context, index) => SizedBox(height: 12.h),
        itemBuilder: (context, index) {
          final allocation = allocations[index];
          final cardKey =
              _cardKeys.putIfAbsent(allocation.machineId, GlobalKey.new);

          return AllocationMachineCard(
            key: cardKey,
            allocation: allocation,
            index: index,
            controller: widget.controller,
            onRemove: () => widget.onConfirmRemove(context, allocation),
            onPickLocation: (alloc) => widget.onPickLocation(context, alloc),
          );
        },
      );
    });
  }
}
