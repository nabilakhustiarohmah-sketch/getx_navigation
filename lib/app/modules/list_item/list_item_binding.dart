
import 'package:get/get.dart';
import 'list_item_controller.dart';

class ListItemBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ListItemController>(
          () => ListItemController(),
    );
  }
}
