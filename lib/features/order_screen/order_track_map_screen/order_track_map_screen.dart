import 'dart:async';
import 'dart:developer';

import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:custom_info_window/custom_info_window.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';

import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:material_ui/material_ui.dart';
import 'package:orderapp/core/styling/app_assets.dart';
import 'package:orderapp/core/styling/app_colors.dart';
import 'package:orderapp/core/utils/animated_snack_dialog.dart';
import 'package:orderapp/core/utils/location_services.dart';
import 'package:orderapp/core/widgets/spacing_widgets.dart';
import 'package:orderapp/features/order_screen/cubit/order_cubit.dart';
import 'package:orderapp/features/order_screen/cubit/order_state.dart';
import 'package:orderapp/features/order_screen/model/order_model.dart';

class OrderTrackMapScreen extends StatefulWidget {
  final OrderModel order;
  const OrderTrackMapScreen({required this.order, super.key});

  @override
  State<OrderTrackMapScreen> createState() => _OrderTrackMapScreenState();
}

class _OrderTrackMapScreenState extends State<OrderTrackMapScreen> {
  // ignore: unused_field
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  // ignore: unused_field
  final CustomInfoWindowController _customInfoWindowController =
      CustomInfoWindowController();

  Set<Marker> markers = {};

  Map<PolylineId, Polyline> polylines = {};
  List<LatLng> polylineCoordinates = [];
  PolylinePoints polylinePoints = PolylinePoints(apiKey: "YOUR_API_KEY");
  String googleApiKey = "Plase provied your Api Key";

  LatLng? currentUserLocation;
  Future<void> lodeOrderLocationAndUserMarker(OrderModel order) async {
    final Uint8List markerIcon = await LocationServices.getBytesFromAsset(
      AppAssets.order,
      50,
    );
    final Uint8List usermarkerIcon = await LocationServices.getBytesFromAsset(
      AppAssets.truck,
      50,
    );

    // ignore: unused_local_variable
    final Marker marker = Marker(
      icon: BitmapDescriptor.bytes(markerIcon),
      markerId: MarkerId(order.orderId.toString()),
      position: LatLng(
        order.orderLat ?? 29.349067871187188,
        order.orderLong ?? 25.35688586755943,
      ),
      // دي بتضيف ليا معلومات عللى المالكر لما اقف عليها
      // ده الامر الي بتطلبه لما تضغط عليه
      onTap: () {
        _customInfoWindowController.addInfoWindow!(
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "oreder_Id: #${order.orderId}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "oreder name: ${order.orderName}",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "oreder date: ${order.orderDate}",
                      style: TextStyle(fontSize: 17),
                    ),
                    Text(
                      "oreder status: ${order.orderStatus}",
                      style: TextStyle(fontSize: 17, color: Colors.green),
                    ),
                    HeightSpace(10.h),
                  ],
                ),
              ),
            ),
          ),
          LatLng(
            order.orderLat ?? 29.349067871187188,
            order.orderLong ?? 25.35688586755943,
          ),
        );
        // ignore: avoid_print
      },

      // ده بيسمح ليك تغير مكان الmark الي محطوطه
    );
    // ignore: non_constant_identifier_names, unused_local_variable
    final Marker trackMarker = Marker(
      icon: BitmapDescriptor.bytes(usermarkerIcon),
      markerId: MarkerId(FirebaseAuth.instance.currentUser!.uid),
      position:
          currentUserLocation ?? LatLng(29.349067871187188, 25.35688586755943),
      // دي بتضيف ليا معلومات عللى المالكر لما اقف عليها
      // ده الامر الي بتطلبه لما تضغط عليه
      onTap: () {
        _customInfoWindowController.addInfoWindow!(
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "oreder_Id: #${order.orderId}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "oreder name: ${order.orderName}",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "oreder date: ${order.orderDate}",
                      style: TextStyle(fontSize: 17),
                    ),
                    Text(
                      "oreder status: ${order.orderStatus}",
                      style: TextStyle(fontSize: 17, color: Colors.green),
                    ),
                    HeightSpace(10.h),
                  ],
                ),
              ),
            ),
          ),
          LatLng(
            currentUserLocation?.latitude ?? 29.349067871187188,
            currentUserLocation?.longitude ?? 25.35688586755943,
          ),
        );
        // ignore: avoid_print
      },
    );

    markers.addAll({marker, trackMarker});
    setState(() {});
  }

  Future<void> getCurrentPositionAndAnimated() async {
    try {
      Position position = await LocationServices.determinePosition();
      currentUserLocation = LatLng(position.latitude, position.longitude);
      _animateToPosition(LatLng(position.latitude, position.longitude));
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> _animateToPosition(LatLng position) async {
    final GoogleMapController controller = await _controller.future;
    await controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: position, zoom: 20),
      ),
    );
  }

  Future<void> _getPolyline() async {
    polylines = {};
    polylineCoordinates = [];
    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      // ignore: deprecated_member_use
      request: PolylineRequest(
        origin: PointLatLng(
          currentUserLocation!.latitude,
          currentUserLocation!.longitude,
        ), // San Francisco
        destination: PointLatLng(
          widget.order.orderLat!,
          widget.order.orderLat!,
        ), // San Jose
        mode: TravelMode.driving,
      ),
    );
    if (result.points.isNotEmpty) {
      // Convert to LatLng for Google Maps
      // ignore: avoid_function_literals_in_foreach_calls
      result.points.forEach((PointLatLng point) {
        polylineCoordinates.add(LatLng(point.latitude, point.longitude));
      });
    }
    _addPolyLine();
  }

  void _addPolyLine() {
    PolylineId id = const PolylineId("poly");
    // ignore: unused_local_variable
    Polyline polyline = Polyline(
      polylineId: id,
      color: AppColors.primaryColor,
      points: polylineCoordinates,
      width: 5,
    );
    setState(() {});
  }

  @override
  void initState() {
    getCurrentPositionAndAnimated();
    _getPolyline();
    ListenToUserLocation();
    getLocatiionThenLoadMarkers();
    super.initState();
  }

  Future<void> getLocatiionThenLoadMarkers() async {
    await getCurrentPositionAndAnimated();
    lodeOrderLocationAndUserMarker(widget.order);
  }

  // ignore: strict_top_level_inference, non_constant_identifier_names
  ListenToUserLocation() {
    // ignore: unused_local_variable
    StreamSubscription<Position> positionStream =
        Geolocator.getPositionStream(
          locationSettings: LocationSettings(distanceFilter: 10),
        ).listen((Position? position) {
          if (position != null) {
            log(position.toString());
            currentUserLocation = LatLng(position.latitude, position.longitude);
            updateTrackMarkerPosition();
            // ignore: use_build_context_synchronously
            context.read<OrderCubit>().sendserNewLocation(
              orderId: widget.order.orderId.toString(),
              userLat: currentUserLocation!.latitude,
              userlong: currentUserLocation!.longitude,
            );
            checkDistanceBetweenTowPoints(LatLng(position.latitude, position.longitude),
            LatLng(widget.order.orderLat!, widget.order.orderLong!)
            );
          }
        });
  }
void checkDistanceBetweenTowPoints(LatLng currentLocaition,LatLng orderLocaition){
double distance =Geolocator.distanceBetween(currentLocaition.latitude, 
currentLocaition.longitude, orderLocaition.latitude, orderLocaition.longitude);
log(distance.toString());
if(distance <100){
  context.read<OrderCubit>().makeOrderDeliverdStutes(orderId: widget.order.orderId.toString());
}
}

  Future<void> updateTrackMarkerPosition() async {
    // ignore: unused_local_variable
    final Uint8List userMarkerIcon = await LocationServices.getBytesFromAsset(
      AppAssets.truck,
      50,
    );
    // ignore: unused_local_variable
    final Marker trackMarker = Marker(
      icon: BitmapDescriptor.bytes(userMarkerIcon),
      markerId: MarkerId(widget.order.orderId.toString()),
      position:
          currentUserLocation ?? LatLng(29.349067871187188, 25.35688586755943),
      // دي بتضيف ليا معلومات عللى المالكر لما اقف عليها
      // ده الامر الي بتطلبه لما تضغط عليه
      onTap: () {
        _customInfoWindowController.addInfoWindow!(
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "oreder_Id: #${widget.order.orderId}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "oreder name: ${widget.order.orderName}",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "oreder date: ${widget.order.orderDate}",
                      style: TextStyle(fontSize: 17),
                    ),
                    Text(
                      "oreder status: ${widget.order.orderStatus}",
                      style: TextStyle(fontSize: 17, color: Colors.green),
                    ),
                    HeightSpace(10.h),
                  ],
                ),
              ),
            ),
          ),
          LatLng(
            currentUserLocation?.latitude ?? 29.349067871187188,
            currentUserLocation?.longitude ?? 25.35688586755943,
          ),
        );
        // ignore: avoid_print
      },

      // ده بيسمح ليك تغير مكان الmark الي محطوطه
    );
    markers.remove(trackMarker);
    markers.add(trackMarker);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<OrderCubit,OrderState>(
     listener: (context, state) {
      if(state is OrderDeliverdStates){
        showAnimatedSnackDialog(context,message:state.message,type: AnimatedSnackBarType.success);
        context.pop();
      }
       
     },
          child: Stack(
            children: [
              GoogleMap(
                mapType: MapType.terrain,
          
                initialCameraPosition: CameraPosition(
                  target: LatLng(
                    widget.order.orderLat ?? 27.081618526999012,
                    widget.order.orderLong ?? 29.13936999567092,
                  ),
                  zoom: 16,
                ),
                onMapCreated: (GoogleMapController controller) {
                  _controller.complete(controller);
                  _customInfoWindowController.googleMapController = controller;
                },
                onTap: (argument) {
                  _customInfoWindowController.hideInfoWindow!();
                },
                onCameraMove: (position) {
                  _customInfoWindowController.onCameraMove!();
                },
          
                markers: markers,
                polylines: Set.of(polylines.values),
              ),
              CustomInfoWindow(
                controller: _customInfoWindowController,
                height: 175,
                width: 250,
                offset: 50,
              ),
            ],
          )
        
      ),
    );
  }
}
