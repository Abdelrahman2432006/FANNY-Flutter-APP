import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import '../../core/style/colors.dart';

class MyServicesScreen extends StatefulWidget {
  MyServicesScreen({super.key});

  @override
  State<MyServicesScreen> createState() => _MyServicesScreenState();
}

class _MyServicesScreenState extends State<MyServicesScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        backgroundColor: AppColor.primary_color,
        foregroundColor: Colors.white,
        title: Text('My Services'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: [
            Tab(text: "my_services_active".tr),
            Tab(text: "my_services_completed".tr),
            Tab(text: "my_services_cancelled".tr),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _ActiveServicesTab(),
          _CompletedServicesTab(),
          _CancelledServicesTab(),
        ],
      ),
    );
  }
}

class _ActiveServicesTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        _ServiceCard(
          technicianName: 'Ahmed Hassan',
          serviceType: 'Plumber',
          service: 'Installation',
          date: DateTime.now().add(Duration(days: 1)),
          time: TimeOfDay(hour: 14, minute: 0),
          status: 'Scheduled',
          price: 200.0,
          onTap: () => _showServiceDetails(context, 'Active'),
        ),
        SizedBox(height: 12),
        _ServiceCard(
          technicianName: 'Mohamed Ali',
          serviceType: 'Electrician',
          service: 'Repair',
          date: DateTime.now().add(Duration(days: 2)),
          time: TimeOfDay(hour: 10, minute: 0),
          status: 'Confirmed',
          price: 150.0,
          onTap: () => _showServiceDetails(context, 'Active'),
        ),
      ],
    );
  }
}

class _CompletedServicesTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        _ServiceCard(
          technicianName: 'Omar Khaled',
          serviceType: 'Carpenter',
          service: 'Maintenance',
          date: DateTime.now().subtract(Duration(days: 3)),
          time: TimeOfDay(hour: 16, minute: 0),
          status: 'Completed',
          price: 120.0,
          onTap: () => _showServiceDetails(context, 'Completed'),
        ),
        SizedBox(height: 12),
        _ServiceCard(
          technicianName: 'Youssef Ahmed',
          serviceType: 'AC Technician',
          service: 'Installation',
          date: DateTime.now().subtract(Duration(days: 7)),
          time: TimeOfDay(hour: 12, minute: 0),
          status: 'Completed',
          price: 300.0,
          onTap: () => _showServiceDetails(context, 'Completed'),
        ),
        SizedBox(height: 12),
        _ServiceCard(
          technicianName: 'Hassan Mohamed',
          serviceType: 'Painter',
          service: 'Consultation',
          date: DateTime.now().subtract(Duration(days: 10)),
          time: TimeOfDay(hour: 9, minute: 0),
          status: 'Completed',
          price: 80.0,
          onTap: () => _showServiceDetails(context, 'Completed'),
        ),
      ],
    );
  }
}

class _CancelledServicesTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        _ServiceCard(
          technicianName: 'Ali Hassan',
          serviceType: 'Plumber',
          service: 'Emergency Service',
          date: DateTime.now().subtract(Duration(days: 5)),
          time: TimeOfDay(hour: 20, minute: 0),
          status: 'Cancelled',
          price: 250.0,
          onTap: () => _showServiceDetails(context, 'Cancelled'),
        ),
      ],
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String technicianName;
  final String serviceType;
  final String service;
  final DateTime date;
  final TimeOfDay time;
  final String status;
  final double price;
  final VoidCallback onTap;

  _ServiceCard({
    required this.technicianName,
    required this.serviceType,
    required this.service,
    required this.date,
    required this.time,
    required this.status,
    required this.price,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: AppColor.primary_color,
                    child: Text(
                      technicianName.split(' ').map((e) => e[0]).join(),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          technicianName,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColor.primary_color,
                          ),
                        ),
                        Text(
                          serviceType,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  _StatusChip(status: status),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.work, size: 16, color: Colors.grey[600]),
                  SizedBox(width: 4),
                  Text(
                    service,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.attach_money, size: 16, color: Colors.grey[600]),
                  SizedBox(width: 4),
                  Text(
                    '${price.toStringAsFixed(0)}'+ "service_price_currency".tr,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primary_color,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: Colors.grey[600]),
                  SizedBox(width: 4),
                  Text(
                    '${date.day}/${date.month}/${date.year}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(width: 16),
                  Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                  SizedBox(width: 4),
                  Text(
                    time.format(context),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'scheduled':
        backgroundColor = Colors.blue[100]!;
        textColor = Colors.blue[700]!;
        break;
      case 'confirmed':
        backgroundColor = Colors.orange[100]!;
        textColor = Colors.orange[700]!;
        break;
      case 'completed':
        backgroundColor = Colors.green[100]!;
        textColor = Colors.green[700]!;
        break;
      case 'cancelled':
        backgroundColor = Colors.red[100]!;
        textColor = Colors.red[700]!;
        break;
      default:
        backgroundColor = Colors.grey[100]!;
        textColor = Colors.grey[700]!;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
    );
  }
}

void _showServiceDetails(BuildContext context, String status) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "service_details_title".tr,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primary_color,
                    ),
                  ),
                  SizedBox(height: 20),
                  
                  // Service Info Card
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColor.primary_color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        _DetailRow(label:"service_label_technician".tr,  value:'Ahmed Hassan' ),
                        _DetailRow(label:"service_label_type".tr, value: 'Plumber'),
                        _DetailRow(label:"service_label_service".tr, value: 'Installation'),
                        _DetailRow(label:"service_label_date".tr,  value:'15/12/2024'),
                        _DetailRow(label:"service_label_time".tr, value: '2:00 PM'),
                        _DetailRow(label:"service_label_price".tr, value: '200 EGP'),
                        _DetailRow(label:"service_label_status".tr, value: status),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 20),
                  
                  // Action Buttons
                  if (status == 'Active' || status == 'Scheduled' || status == 'Confirmed') ...[
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                          _showCancelDialog(context);
                        },
                        child: Text(
                          "cancel_service".tr,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                  ],
                  
                  if (status == 'Completed') ...[
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.primary_color,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                          _showRateDialog(context);
                        },
                        child: Text(
                          "rate_service".tr,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    SizedBox(height: 12),
                  ],
                  
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: AppColor.primary_color),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        "close".tr,
                        style: TextStyle(color: AppColor.primary_color),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

void _showCancelDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("cancel_service".tr),
      content: Text("cancel_service_question".tr),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text( "cancel_service_no".tr),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text( "cancel_service_success".tr),
                backgroundColor: Colors.green,
              ),
            );
          },
          child: Text("cancel_service_yes".tr),
        ),
      ],
    ),
  );
}

void _showRateDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("rate_service".tr),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("rate_service_question".tr),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("rate_service_thanks".tr),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                icon: Icon(
                  Icons.star,
                  color: Colors.amber,
                  size: 32,
                ),
              );
            }),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text("cancel_service_btn".tr),
        ),
      ],
    ),
  );
}
