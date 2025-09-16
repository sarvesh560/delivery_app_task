import 'dart:async';
import 'dart:ui';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../app/constants/app_colors.dart';
import '../../../app/constants/app_text_styles.dart';
import '../../../app/constants/app_values.dart';
import '../../../app/responsive/screen_utils.dart';
import '../../../data/services/location_service.dart';
import '../viewmodels/order_vm.dart';

class AssignedOrderView extends StatefulWidget {
  const AssignedOrderView({super.key});

  @override
  State<AssignedOrderView> createState() => _AssignedOrderViewState();
}

class _AssignedOrderViewState extends State<AssignedOrderView>
    with SingleTickerProviderStateMixin {
  final vm = Get.find<OrderVM>();
  Timer? timer;
  GoogleMapController? _mapController;

  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _requestLocationPermission();

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();

    // Update driver location every 10 seconds
    timer = Timer.periodic(const Duration(seconds: 10), (t) async {
      final pos = await LocationService.getCurrentPosition();
      debugPrint('Mock sending location: ${pos.latitude}, ${pos.longitude}');
      vm.updateDistanceToTarget();
    });
  }

  Future<void> _requestLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      await Geolocator.requestPermission();
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  Set<Marker> _buildMarkers(dynamic o) {
    return {
      Marker(
        markerId: const MarkerId('R'),
        position: LatLng(o.restaurantLat, o.restaurantLng),
        infoWindow: const InfoWindow(title: "Restaurant"),
      ),
      Marker(
        markerId: const MarkerId('C'),
        position: LatLng(o.customerLat, o.customerLng),
        infoWindow: const InfoWindow(title: "Customer"),
      ),
    };
  }

  CameraPosition _initialCamera(dynamic o) {
    return CameraPosition(
      target: LatLng(o.restaurantLat, o.restaurantLng),
      zoom: 14,
    );
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtilHelper.init(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Assigned Order'),
        elevation: 0,
        backgroundColor: AppColors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Get.toNamed('/history'),
          ),
        ],
      ),
      body: Obx(() {
        final o = vm.currentOrder.value;
        if (o == null) {
          return Center(
            child: Text(
              'No order assigned',
              style: AppTextStyles.heading2.copyWith(
                fontSize: ScreenUtilHelper.fontSize(20),
              ),
            ),
          );
        }

        return Stack(
          children: [
            // Gradient Background
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtilHelper.width(AppValues.paddingM),
                vertical: ScreenUtilHelper.height(100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Glassmorphic Order Card
                  ClipRRect(
                    borderRadius:
                    BorderRadius.circular(ScreenUtilHelper.radius(AppValues.radiusL)),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.white.withOpacity(0.2),
                          borderRadius:
                          BorderRadius.circular(ScreenUtilHelper.radius(AppValues.radiusL)),
                          border: Border.all(color: Colors.white24),
                          boxShadow: AppValues.mediumShadow,
                        ),
                        padding: EdgeInsets.all(
                          ScreenUtilHelper.width(AppValues.paddingL),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Order #${o.id}",
                                style: AppTextStyles.heading2.copyWith(
                                  fontSize: ScreenUtilHelper.fontSize(18),
                                )),
                            SizedBox(height: ScreenUtilHelper.height(AppValues.paddingS)),
                            _infoRow(Icons.restaurant, o.restaurantName),
                            _infoRow(Icons.person, o.customerName),
                            _infoRow(Icons.attach_money,
                                "\$${o.amount.toStringAsFixed(2)}"),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.height(AppValues.paddingL)),

                  // Google Map Card
                  ClipRRect(
                    borderRadius:
                    BorderRadius.circular(ScreenUtilHelper.radius(AppValues.radiusL)),
                    child: Container(
                      height: ScreenUtilHelper.height(300),
                      decoration: BoxDecoration(
                        boxShadow: AppValues.heavyShadow,
                        borderRadius:
                        BorderRadius.circular(ScreenUtilHelper.radius(AppValues.radiusL)),
                      ),
                      child: GoogleMap(
                        initialCameraPosition: _initialCamera(o),
                        markers: _buildMarkers(o),
                        onMapCreated: (c) => _mapController = c,
                        myLocationEnabled: true,
                        myLocationButtonEnabled: true,
                        mapType: MapType.normal,
                      ),
                    ),
                  ),
                  SizedBox(height: ScreenUtilHelper.height(AppValues.paddingL)),

                  // Distance
                  Obx(() => TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                        begin: 0, end: vm.distanceToTarget.value),
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOut,
                    builder: (context, value, child) => Text(
                      'Distance to target: ${value.toStringAsFixed(1)} m',
                      style: AppTextStyles.heading2.copyWith(
                        fontSize: ScreenUtilHelper.fontSize(18),
                      ),
                    ),
                  )),
                  SizedBox(height: ScreenUtilHelper.height(AppValues.paddingL)),

                  // Progress Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            final url =
                                'https://www.google.com/maps/dir/?api=1&destination=${o.restaurantLat},${o.restaurantLng}&travelmode=driving';
                            launchUrl(Uri.parse(url));
                          },
                          icon: const Icon(Icons.navigation,
                              color: AppColors.white),
                          label: const Text('Navigate',
                              style: AppTextStyles.button),
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              vertical: ScreenUtilHelper.height(AppValues.paddingM),
                            ),
                            backgroundColor: AppColors.deepPurple,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                ScreenUtilHelper.radius(AppValues.radiusM),
                              ),
                            ),
                            elevation: 8,
                          ),
                        ),
                      ),
                      SizedBox(width: ScreenUtilHelper.width(AppValues.paddingM)),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async => await vm.progressStage(),
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              vertical: ScreenUtilHelper.height(AppValues.paddingM),
                            ),
                            backgroundColor: AppColors.orangeAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                ScreenUtilHelper.radius(AppValues.radiusM),
                              ),
                            ),
                            elevation: 8,
                          ),
                          child: Obx(() => Text(
                            vm.currentStageButtonText,
                            style: AppTextStyles.button,
                          )),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: ScreenUtilHelper.height(AppValues.paddingS),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.white70),
          SizedBox(width: ScreenUtilHelper.width(AppValues.paddingM)),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.bodyWhite.copyWith(
                fontSize: ScreenUtilHelper.fontSize(14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
