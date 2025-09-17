class BookingModel {
  final String id;
  final String handymanId;
  final String handymanName;
  final String serviceType;
  final DateTime date;
  final String time;
  final String address;
  final String status;
  final double price;

  BookingModel({
    required this.id,
    required this.handymanId,
    required this.handymanName,
    required this.serviceType,
    required this.date,
    required this.time,
    required this.address,
    required this.status,
    required this.price,
  });
}
