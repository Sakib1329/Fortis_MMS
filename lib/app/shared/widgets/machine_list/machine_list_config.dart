/// Copy and labels for [MachineListBody].
class MachineListConfig {
  const MachineListConfig({
    required this.emptyMessage,
    required this.listTitle,
    required this.searchHint,
    required this.filterSheetTitle,
  });

  final String emptyMessage;
  final String listTitle;
  final String searchHint;
  final String filterSheetTitle;

  static const allocation = MachineListConfig(
    emptyMessage: 'No allocations found.',
    listTitle: 'Allocation History',
    searchHint: 'Search by machine name...',
    filterSheetTitle: 'Filter Allocations',
  );

  static const inventory = MachineListConfig(
    emptyMessage: 'No machines found.',
    listTitle: 'Machine Inventory',
    searchHint: 'Search by machine name...',
    filterSheetTitle: 'Filter Machines',
  );
}
