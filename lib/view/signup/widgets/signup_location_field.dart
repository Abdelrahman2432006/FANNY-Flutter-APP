import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationField extends StatelessWidget {
  final TextEditingController controller;
  const LocationField({super.key, required this.controller});

  Future<void> _getLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        Get.snackbar( "signup_error_snackbar".tr, "signup_enable_location_snackbar".tr);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          Get.snackbar("signup_error_snackbar".tr,  "signup_location_permission_snackbar".tr);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        Get.snackbar("signup_error_snackbar".tr, "signup_location_permission_denied_snackbar".tr);
        return;
      }

      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks =
      await placemarkFromCoordinates(pos.latitude, pos.longitude);

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        controller.text = "${place.street}, ${place.locality}, ${place.country}";
      } else {
        controller.text = "${pos.latitude}, ${pos.longitude}";
      }
    } catch (e) {
      Get.snackbar("signup_error_snackbar".tr, e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: controller,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "signup_enter_location".tr;
              }
              return null;
            },
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.grey.shade300,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              prefixIcon:  Icon(Icons.location_on),
              hintText: "signup_location_hint".tr,
            ),
          ),
        ),
         SizedBox(width: 10),
        IconButton(
          icon:  Icon(Icons.my_location, color: Colors.blue),
          onPressed: _getLocation,
        ),
      ],
    );
  }
}
