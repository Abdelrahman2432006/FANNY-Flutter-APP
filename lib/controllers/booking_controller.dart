import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/booking_model.dart';

class BookingController extends GetxController {
  static BookingController get to => Get.find();

  var bookings = <BookingModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadBookings();
  }

  void loadBookings() {
    bookings.value = [
      BookingModel(
        id: '1',
        handymanId: '1',
        handymanName: 'Ahmed Mohamed',
        serviceType: 'Plumber',
        date: DateTime.now().add(Duration(days: 1)),
        time: '10:00 AM',
        address: 'Cairo, Egypt',
        status: 'Pending',
        price: 150.0,
      ),
    ];
  }

  Future<void> createBooking({
    required String handymanId,
    required String handymanName,
    required String serviceType,
    required DateTime date,
    required String time,
    required String address,
    required double price,
  }) async {
    try {
      isLoading.value = true;
      
      final newBooking = BookingModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        handymanId: handymanId,
        handymanName: handymanName,
        serviceType: serviceType,
        date: date,
        time: time,
        address: address,
        status: 'Pending',
        price: price,
      );
      
      bookings.add(newBooking);
      
      Get.snackbar(
        'Success',
        'Booking created successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to create booking',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void updateBookingStatus(String bookingId, String status) {
    final index = bookings.indexWhere((booking) => booking.id == bookingId);
    if (index != -1) {
      final booking = bookings[index];
      bookings[index] = BookingModel(
        id: booking.id,
        handymanId: booking.handymanId,
        handymanName: booking.handymanName,
        serviceType: booking.serviceType,
        date: booking.date,
        time: booking.time,
        address: booking.address,
        status: status,
        price: booking.price,
      );
    }
  }
}
