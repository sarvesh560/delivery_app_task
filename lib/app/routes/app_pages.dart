import 'package:get/get.dart';
import '../../feature/home/views/assigned_order_view.dart';
import '../../feature/home/views/order_history_view.dart';
import '../../feature/login/view/login_view.dart';
import '../bindings/order_bindings.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = AppRoutes.login;

  static final routes = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
    ),
    GetPage(
      name: AppRoutes.order,
      page: () => AssignedOrderView(),
      binding: OrderBinding(),
    ),
    GetPage(
      name: AppRoutes.history,
      page: () => const OrderHistoryView(),
      binding: OrderBinding(),
    ),
  ];
}
