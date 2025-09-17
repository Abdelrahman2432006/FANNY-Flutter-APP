import 'package:flutter/material.dart';
import '../../core/style/colors.dart';

class NotificationsScreen extends StatefulWidget {
  NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _bookingNotifications = true;
  bool _promotionNotifications = true;
  bool _reminderNotifications = true;
  bool _communityNotifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        backgroundColor: AppColor.primary_color,
        foregroundColor: AppColor.white,
        title: Text('Notifications'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColor.primary_color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.notifications_active,
                    size: 48,
                    color: AppColor.primary_color,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Manage Your Notifications',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primary_color,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Choose what notifications you want to receive',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColor.primary_color.withOpacity(0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),

            Text(
              'Notification Settings',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColor.primary_color,
              ),
            ),
            SizedBox(height: 16),

            _NotificationTile(
              icon: Icons.book_online,
              title: 'Booking Notifications',
              subtitle: 'Get notified about your service bookings',
              value: _bookingNotifications,
              onChanged: (value) {
                setState(() {
                  _bookingNotifications = value;
                });
              },
            ),
            SizedBox(height: 12),

            _NotificationTile(
              icon: Icons.local_offer,
              title: 'Promotions & Offers',
              subtitle: 'Receive special offers and discounts',
              value: _promotionNotifications,
              onChanged: (value) {
                setState(() {
                  _promotionNotifications = value;
                });
              },
            ),
            SizedBox(height: 12),

            _NotificationTile(
              icon: Icons.schedule,
              title: 'Reminders',
              subtitle: 'Get reminded about upcoming appointments',
              value: _reminderNotifications,
              onChanged: (value) {
                setState(() {
                  _reminderNotifications = value;
                });
              },
            ),
            SizedBox(height: 12),

            _NotificationTile(
              icon: Icons.people,
              title: 'Community Updates',
              subtitle: 'Stay updated with community activities',
              value: _communityNotifications,
              onChanged: (value) {
                setState(() {
                  _communityNotifications = value;
                });
              },
            ),
            SizedBox(height: 32),

            Text(
              'Recent Notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColor.primary_color,
              ),
            ),
            SizedBox(height: 16),

            _NotificationItem(
              icon: Icons.check_circle,
              title: 'Service Completed',
              subtitle: 'Your plumbing service has been completed successfully',
              time: '2 hours ago',
              isRead: false,
            ),
            SizedBox(height: 12),

            _NotificationItem(
              icon: Icons.schedule,
              title: 'Upcoming Appointment',
              subtitle: 'You have an appointment with Ahmed Hassan tomorrow at 2:00 PM',
              time: '1 day ago',
              isRead: true,
            ),
            SizedBox(height: 12),

            _NotificationItem(
              icon: Icons.local_offer,
              title: 'Special Offer',
              subtitle: 'Get 20% off on your next AC maintenance service',
              time: '3 days ago',
              isRead: true,
            ),
            SizedBox(height: 12),

            _NotificationItem(
              icon: Icons.payment,
              title: 'Payment Confirmed',
              subtitle: 'Your payment of 200 EGP has been confirmed',
              time: '1 week ago',
              isRead: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  _NotificationTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor.primary_color.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColor.primary_color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: AppColor.primary_color,
              size: 20,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColor.primary_color,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColor.primary_color.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColor.primary_color,
          ),
        ],
      ),
    );
  }
}

class _NotificationItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;
  final bool isRead;

  _NotificationItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isRead,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isRead ? AppColor.white : AppColor.primary_color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isRead ? AppColor.primary_color.withOpacity(0.2) : AppColor.primary_color.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isRead ? AppColor.primary_color.withOpacity(0.1) : AppColor.primary_color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: AppColor.primary_color,
              size: 20,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                    color: AppColor.primary_color,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColor.primary_color.withOpacity(0.7),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColor.primary_color.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
          if (!isRead)
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: AppColor.primary_color,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
