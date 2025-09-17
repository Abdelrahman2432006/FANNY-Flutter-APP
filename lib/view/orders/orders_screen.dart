import 'package:flutter/material.dart';
import 'package:get/Get.dart';
import '../../core/style/colors.dart';

class Order {
  final String id;
  final String serviceName;
  final String handymanName;
  final String date;
  late final String status;
  final String price;
  final String imagePath;

  Order({
    required this.id,
    required this.serviceName,
    required this.handymanName,
    required this.date,
    required this.status,
    required this.price,
    required this.imagePath,
  });
}

class OrdersScreen extends StatefulWidget {
  OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<Order> orders = [
    Order(
      id: 'ORD001',
      serviceName: 'Plumber',
      handymanName: 'Ahmed Mohamed',
      date: '2024-01-15',
      status: "orders_status_completed",
      price: '150 EGP',
      imagePath: 'assets/images/image_home/Ellipse 124.png',
    ),
    Order(
      id: 'ORD002',
      serviceName: 'Electrician',
      handymanName: 'Karim Ahmed',
      date: '2024-01-14',
      status: "orders_status_in_progress",
      price: '200 EGP',
      imagePath: 'assets/images/image_home/Ellipse 124.png',
    ),
    Order(
      id: 'ORD003',
      serviceName: 'AC Technician',
      handymanName: 'Mostafa Ahmed',
      date: '2024-01-13',
      status: "orders_status_pending",
      price: '300 EGP',
      imagePath: 'assets/images/image_home/Ellipse 124.png',
    ),
    Order(
      id: 'ORD004',
      serviceName: 'Painter',
      handymanName: 'Samir Mohamed',
      date: '2024-01-12',
      status: "orders_status_cancelled",
      price: '250 EGP',
      imagePath: 'assets/images/image_home/Ellipse 124.png',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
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
        foregroundColor: AppColor.white,
        title: Text("orders_title".tr),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColor.white,
          labelColor: AppColor.white,
          unselectedLabelColor: AppColor.white2,
          tabs: [
            Tab(text: "orders_tab_all".tr),
            Tab(text: "orders_tab_pending".tr),
            Tab(text: "orders_tab_in_progress".tr),
            Tab(text: "orders_tab_completed".tr),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrdersList(orders),
          _buildOrdersList(orders
              .where((order) => order.status == "orders_status_pending")
              .toList()),
          _buildOrdersList(orders
              .where((order) => order.status == "orders_status_in_progress")
              .toList()),
          _buildOrdersList(orders
              .where((order) => order.status == "orders_status_completed")
              .toList()),
        ],
      ),
    );
  }

  Widget _buildOrdersList(List<Order> ordersList) {
    if (ordersList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 80,
              color: AppColor.gray,
            ),
            SizedBox(height: 16),
            Text(
              "orders_no_found".tr,
              style: TextStyle(
                fontSize: 18,
                color: AppColor.gray,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "orders_no_found_desc".tr,
              style: TextStyle(
                fontSize: 14,
                color: AppColor.gray2,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: ordersList.length,
      itemBuilder: (context, index) {
        final order = ordersList[index];
        return _buildOrderCard(order);
      },
    );
  }

  Widget _buildOrderCard(Order order) {
    Color statusColor = _getStatusColor(order.status);

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage(order.imagePath),
                backgroundColor: AppColor.gray,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.serviceName,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColor.primary_color,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      order.handymanName,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColor.gray,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  order.status.tr,
                  style: TextStyle(
                    fontSize: 12,
                    color: statusColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "orders_id".tr + '${order.id}',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColor.gray2,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "orders_date".tr + '${order.date}',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColor.gray2,
                    ),
                  ),
                ],
              ),
              Text(
                order.price,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColor.primary_color,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primary_color,
                    foregroundColor: AppColor.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    _showOrderDetails(order);
                  },
                  child: Text("orders_btn_view_details".tr),
                ),
              ),
              SizedBox(width: 8),
              if (order.status == "orders_status_pending" || order.status == "orders_status_in_progress")
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColor.red,
                      side: BorderSide(color: AppColor.red),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      _cancelOrder(order);
                    },
                    child: Text("orders_btn_cancel".tr),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case "orders_status_pending":
        return AppColor.amber;
      case "orders_status_in_progress":
        return AppColor.blue;
      case "orders_status_completed":
        return Colors.green;
      case "orders_status_cancelled":
        return AppColor.red;
      default:
        return AppColor.gray;
    }
  }

  void _showOrderDetails(Order order) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("orders_dialog_details".tr),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("orders_id".tr + '${order.id}'),
            Text("orders_service".tr + '${order.serviceName}'),
            Text("orders_handyman".tr + '${order.handymanName}'),
            Text("orders_date".tr + '${order.date}'),
            Text("orders_status".tr + '${order.status.tr}'),
            Text("orders_price".tr + '${order.price}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("orders_dialog_close".tr),
          ),
        ],
      ),
    );
  }

  void _cancelOrder(Order order) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("orders_dialog_cancel_title".tr),
        content: Text("orders_dialog_cancel_msg".tr),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("orders_dialog_cancel_no".tr),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                order.status = "orders_status_cancelled";
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("orders_cancelled_snackbar".tr)),
              );
            },
            child: Text("orders_dialog_cancel_yes".tr),
          ),
        ],
      ),
    );
  }
}
