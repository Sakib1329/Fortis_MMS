import 'package:get/get.dart';
import 'base_controller.dart';
import '../error/app_error.dart';

abstract class BasePaginationController<T> extends BaseController {
  final RxList<T> items = <T>[].obs;
  final RxBool isLoadingMore = false.obs;
  final RxBool hasReachedEnd = false.obs;

  int _page = 1;
  final int pageSize;

  BasePaginationController({this.pageSize = 20});

  /// Subclasses implement this
  Future<List<T>> fetchPage(int page, int size);

  @override
  void onInit() {
    super.onInit();
    loadFirstPage();
  }

  Future<void> loadFirstPage() async {
    _page = 1;
    hasReachedEnd.value = false;
    items.clear();
    await runAsync(() async {
      final result = await fetchPage(_page, pageSize);
      items.assignAll(result);
      if (result.length < pageSize) hasReachedEnd.value = true;
    });
  }

  Future<void> loadNextPage() async {
    if (isLoadingMore.value || hasReachedEnd.value || isLoading.value) return;
    isLoadingMore.value = true;
    try {
      _page++;
      final result = await fetchPage(_page, pageSize);
      items.addAll(result);
      if (result.length < pageSize) hasReachedEnd.value = true;
    } on AppError catch (e) {
      _page--; // rollback on failure
      setError(e);
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> onRefresh() => loadFirstPage();
}
