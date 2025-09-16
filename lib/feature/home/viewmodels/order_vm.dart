import 'package:get/get.dart';

import '../../../data/models/order.dart';
import '../../../data/services/location_service.dart';

enum OrderStage { idle, started, arrivedRestaurant, pickedUp, arrivedCustomer, delivered }

class OrderVM extends GetxController {
  var currentOrder = Rxn<Order>();
  var stage = OrderStage.idle.obs;
  var distanceToTarget = 9999.0.obs;
  var orderHistory = <Order>[].obs;
  var simulateNotifications = true.obs;

  void assignDummyOrder() {
    currentOrder.value = Order(
      id: 'ORD123',
      restaurantName: 'Pizza Place',
      restaurantLat: 37.422,
      restaurantLng: -122.084,
      customerName: 'John Doe',
      customerLat: 37.427,
      customerLng: -122.091,
      amount: 15.50,
    );
    stage.value = OrderStage.idle;
  }

  Future<void> updateDistanceToTarget() async {
    if (currentOrder.value == null) return;
    final pos = await LocationService.getCurrentPosition();
    if (stage.value == OrderStage.started) {
      distanceToTarget.value = LocationService.calculateDistance(
        pos.latitude,
        pos.longitude,
        currentOrder.value!.restaurantLat,
        currentOrder.value!.restaurantLng,
      );
    } else if (stage.value == OrderStage.pickedUp) {
      distanceToTarget.value = LocationService.calculateDistance(
        pos.latitude,
        pos.longitude,
        currentOrder.value!.customerLat,
        currentOrder.value!.customerLng,
      );
    }
  }

  Future<void> progressStage() async {
    if (currentOrder.value == null) return;
    await updateDistanceToTarget();

    switch (stage.value) {
      case OrderStage.idle:
        stage.value = OrderStage.started;
        break;

      case OrderStage.started:
        if (distanceToTarget.value <= 50) {
          stage.value = OrderStage.arrivedRestaurant;
        } else {
          Get.snackbar(
            "Too Far",
            "You are ${distanceToTarget.value.toStringAsFixed(1)}m away. Get within 50m to mark Arrived.",
            snackPosition: SnackPosition.BOTTOM,
          );
        }
        break;

      case OrderStage.arrivedRestaurant:
        stage.value = OrderStage.pickedUp;
        break;

      case OrderStage.pickedUp:
        if (distanceToTarget.value <= 50) {
          stage.value = OrderStage.arrivedCustomer;
        } else {
          Get.snackbar(
            "Too Far",
            "You are ${distanceToTarget.value.toStringAsFixed(1)}m away. Get within 50m to mark Arrived at Customer.",
            snackPosition: SnackPosition.BOTTOM,
          );
        }
        break;

      case OrderStage.arrivedCustomer:
        stage.value = OrderStage.delivered;
        orderHistory.add(currentOrder.value!);
        assignDummyOrder(); // reset with a new dummy order
        break;

      case OrderStage.delivered:
        Get.snackbar("Trip Completed", "This order has already been delivered.");
        break;
    }
  }
  // 🔑 Button label getter
  String get currentStageButtonText {
    switch (stage.value) {
      case OrderStage.idle:
        return "Start Trip";
      case OrderStage.started:
        return "Arrived at Restaurant";
      case OrderStage.arrivedRestaurant:
        return "Picked Up";
      case OrderStage.pickedUp:
        return "Arrived at Customer";
      case OrderStage.arrivedCustomer:
        return "Delivered";
      case OrderStage.delivered:
        return "Trip Completed";
    }
  }
}