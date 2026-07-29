import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'base_controller.dart';

abstract class BaseView<T extends BaseController> extends GetView<T> {
  const BaseView({super.key});

  // Subclasses override this instead of build()
  Widget buildView(BuildContext context);

  // Override to add scaffold wrapper behavior
  bool get wrapWithScaffold => false;
  PreferredSizeWidget? buildAppBar(BuildContext context) => null;
  Widget? buildFloatingActionButton(BuildContext context) => null;
  Widget? buildBottomNavigationBar(BuildContext context) => null;
  Color? get backgroundColor => null;

  @override
  Widget build(BuildContext context) {
    if (!wrapWithScaffold) return buildView(context);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: buildAppBar(context),
      floatingActionButton: buildFloatingActionButton(context),
      bottomNavigationBar: buildBottomNavigationBar(context),
      body: buildView(context),
    );
  }
}
