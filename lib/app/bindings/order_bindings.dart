import 'package:get/get.dart';
import '../../feature/home/viewmodels/order_vm.dart';

class OrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OrderVM>(() => OrderVM());
  }
}
