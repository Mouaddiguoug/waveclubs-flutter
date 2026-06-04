import '../../constants/api_constants.dart';
import '../models/booking_model.dart';
import 'base_provider.dart';

class BookingsProvider extends BaseProvider {
  Future<List<BookingModel>> fetchMyBookings() async {
    try {
      final response = await dio.get(ApiConstants.BOOKINGS);
      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> bookingsJson =
            response.data['bookings'] ?? response.data['data'] ?? [];
        return bookingsJson
            .map((json) => BookingModel.fromJson(Map<String, dynamic>.from(json)))
            .toList();
      }
      return [];
    } catch (e) {
      logger.e('Failed to fetch bookings', error: e);
      return [];
    }
  }

  Future<bool> cancelBooking(String bookingId) async {
    try {
      final response =
      await dio.patch('${ApiConstants.BOOKINGS}/$bookingId/cancel');
      return response.statusCode == 200;
    } catch (e) {
      logger.e('Failed to cancel booking', error: e);
      return false;
    }
  }
}