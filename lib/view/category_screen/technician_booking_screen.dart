import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/Get.dart';
import '../../core/style/colors.dart';
import 'technician_payment_screen.dart';

class TechnicianBookingScreen extends StatefulWidget {
  final String name;
  final String jobTitle;
  final int rate;
  final String imagePath;

  TechnicianBookingScreen({
    super.key,
    required this.name,
    required this.jobTitle,
    required this.rate,
    required this.imagePath,
  });

  @override
  State<TechnicianBookingScreen> createState() => _TechnicianBookingScreenState();
}

class _TechnicianBookingScreenState extends State<TechnicianBookingScreen> {
  final TextEditingController _problemController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String _selectedService = 'Installation';
  double _estimatedPrice = 150.0;

  final List<String> _services = [
    'Installation',
    'Repair',
    'Maintenance',
    'Consultation',
    'Emergency_Service',
  ];

  @override
  void dispose() {
    _problemController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now.add(Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(Duration(days: 60)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: 10, minute: 0),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  Future<void> _getLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text( "location_enable".tr),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("location_denied".tr),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("location_denied_forever".tr),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => Center(
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(color: AppColor.primary_color),
                SizedBox(height: 16),
                Text("location_getting".tr),
              ],
            ),
          ),
        ),
      );

      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks =
          await placemarkFromCoordinates(pos.latitude, pos.longitude);

      // Close loading dialog
      Navigator.of(context).pop();

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        _addressController.text = "${place.street}, ${place.locality}, ${place.country}";
      } else {
        _addressController.text = "${pos.latitude}, ${pos.longitude}";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("location_success".tr),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      // Close loading dialog if it's open
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("location_error".tr + '${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _updatePrice() {
    setState(() {
      switch (_selectedService) {
        case 'Installation':
          _estimatedPrice = 200.0;
          break;
        case 'Repair':
          _estimatedPrice = 150.0;
          break;
        case 'Maintenance':
          _estimatedPrice = 100.0;
          break;
        case 'Consultation':
          _estimatedPrice = 80.0;
          break;
        case 'Emergency Service':
          _estimatedPrice = 300.0;
          break;
      }
    });
  }

  void _proceedToPayment() {
    if (_problemController.text.trim().isEmpty || 
        _addressController.text.trim().isEmpty ||
        _selectedDate == null || 
        _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("fill_all_fields".tr),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TechnicianPaymentScreen(
          name: widget.name,
          jobTitle: widget.jobTitle,
          rate: widget.rate,
          imagePath: widget.imagePath,
          service: _selectedService,
          problem: _problemController.text,
          address: _addressController.text,
          date: _selectedDate!,
          time: _selectedTime!,
          price: _estimatedPrice,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        backgroundColor: AppColor.white,
        foregroundColor: AppColor.primary_color,
        title: Text("booking_jobtitle".tr + '${widget.jobTitle}'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Technician Summary
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColor.primary_color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage(widget.imagePath),
                    backgroundColor: AppColor.white,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.name,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.jobTitle,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        Row(
                          children: [
                            Row(
                              children: List.generate(5, (index) {
                                return Icon(
                                  index < widget.rate ? Icons.star : Icons.star_border,
                                  color: Colors.amber,
                                  size: 16,
                                );
                              }),
                            ),
                            SizedBox(width: 4),
                            Text(
                              '${widget.rate}/5',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),

            // Service Type Selection
            Text(
              "service_type".tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColor.primary_color,
              ),
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedService,
                  isExpanded: true,
                  items: _services.map((String service) {
                    return DropdownMenuItem<String>(
                      value: service,
                      child: Text('service_$service'.tr),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        _selectedService = newValue;
                      });
                      _updatePrice();
                    }
                  },
                ),
              ),
            ),
            SizedBox(height: 20),

            // Problem Description
            Text(
              "problem_description".tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColor.primary_color,
              ),
            ),
            SizedBox(height: 12),
            TextField(
              controller: _problemController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "problem_hint".tr,
                fillColor: Colors.grey[100],
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.all(16),
              ),
            ),
            SizedBox(height: 20),

            // Address
            Text(
              "service_address".tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColor.primary_color,
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _addressController,
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: "address_hint".tr,
                      fillColor: Colors.grey[100],
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.all(16),
                      prefixIcon: Icon(Icons.location_on, color: AppColor.primary_color),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Container(
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _getLocation,
                    icon: Icon(Icons.my_location, color: Colors.white),
                    label: Text("gps_button".tr),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primary_color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Date and Time Selection
            Text(
              "schedule".tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColor.primary_color,
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: Icon(Icons.date_range, color: AppColor.primary_color),
                    label: Text(
                      _selectedDate == null
                          ?  "choose_date".tr
                          : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                      style: TextStyle(color: AppColor.primary_color),
                    ),
                    onPressed: _pickDate,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: Icon(Icons.access_time, color: AppColor.primary_color),
                    label: Text(
                      _selectedTime == null
                          ? "choose_time".tr
                          : _selectedTime!.format(context),
                      style: TextStyle(color: AppColor.primary_color),
                    ),
                    onPressed: _pickTime,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),

            // Price Estimate
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColor.primary_color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColor.primary_color.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "estimated_price".tr,
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        '${_estimatedPrice.toStringAsFixed(0)}'+ "price_currency".tr,
                        style: TextStyle(
                          color: AppColor.primary_color,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.attach_money,
                    color: AppColor.primary_color,
                    size: 28,
                  ),
                ],
              ),
            ),
            SizedBox(height: 32),

            // Continue Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary_color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 2,
                ),
                onPressed: _proceedToPayment,
                child: Text(
                  "continue_payment".tr,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
