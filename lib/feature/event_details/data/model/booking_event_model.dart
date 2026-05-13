class BookingEventModel {
  const BookingEventModel({
    required this.success,
    required this.bookingId,
    required this.status,
    required this.eventStatus,
  });

  factory BookingEventModel.fromJson(Map<String, dynamic> json) {
    return BookingEventModel(
      success: json['success'] ?? false,
      bookingId: json['bookingId'] ?? '',
      status: json['status'] ?? '',
      eventStatus: json['eventStatus'] ?? '',
    );
  }
  final bool success;
  final String bookingId;
  final String status;
  final String eventStatus;

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'bookingId': bookingId,
      'status': status,
      'eventStatus': eventStatus,
    };
  }

  BookingEventModel copyWith({
    bool? success,
    String? bookingId,
    String? status,
    String? eventStatus,
  }) {
    return BookingEventModel(
      success: success ?? this.success,
      bookingId: bookingId ?? this.bookingId,
      status: status ?? this.status,
      eventStatus: eventStatus ?? this.eventStatus,
    );
  }

  @override
  String toString() {
    return 'BookingEventModel(success: $success, bookingId: $bookingId, status: $status, eventStatus: $eventStatus)';
  }
}
