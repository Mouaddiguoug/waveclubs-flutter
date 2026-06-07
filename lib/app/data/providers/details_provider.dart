import 'package:logger/logger.dart';
import 'package:waveclubs_flutter/app/data/models/equipment_model.dart';
import 'package:waveclubs_flutter/app/data/models/surf_package_model.dart';

import '../../constants/api_constants.dart';
import 'base_provider.dart';

class DetailsProvider extends BaseProvider {
  // ── Session ────────────────────────────────────────────────
  Future<Map<String, dynamic>?> fetchSession(String id) async {
    try {
      final r = await dio.get('${ApiConstants.SESSIONS}/$id');
      final data = r.data['data'] ?? r.data;
      return Map<String, dynamic>.from(data);
    } catch (e) {
      logger.e('fetchSession error', error: e);
      return null;
    }
  }

  // ── Course ─────────────────────────────────────────────────
  Future<Map<String, dynamic>?> fetchCourse(String id) async {
    try {
      final r = await dio.get('${ApiConstants.COURSES}/$id');
      final data = r.data['data'] ?? r.data;
      return Map<String, dynamic>.from(data);
    } catch (e) {
      logger.e('fetchCourse error', error: e);
      return null;
    }
  }
  // ── Course Template ─────────────────────────────────────────────────
  Future<Map<String, dynamic>?> fetchCourseTemplate(String id) async {
    try {
      final r = await dio.get('/organizations/$id/course-templates');
      final data = r.data['data'] ?? r.data;
      return Map<String, dynamic>.from(data);
    } catch (e) {
      logger.e('fetchCourse error', error: e);
      return null;
    }
  }

  // ── Equipment (rental) ─────────────────────────────────────
  Future<EquipmentModel?> fetchEquipment(String id) async {
    try {
      final r = await dio.get('${ApiConstants.EQUIPMENT}/$id');
      final data = r.data['data'] ?? r.data;
      return EquipmentModel.fromJson(Map<String, dynamic>.from(data));
    } catch (e) {
      logger.e('fetchEquipment error', error: e);
      return null;
    }
  }

  // ── Package (camp) ─────────────────────────────────────────
  Future<SurfPackageModel?> fetchPackage(String id) async {
    try {
      final r = await dio.get('/packages/$id');
      final data = r.data['data'] ?? r.data;
      return SurfPackageModel.fromJson(Map<String, dynamic>.from(data));
    } catch (e) {
      logger.e('fetchPackage error', error: e);
      return null;
    }
  }

  // ── Booking ────────────────────────────────────────────────
  Future<bool> bookItem({
    required String type,   // session | course | rental | package
    required String itemId,
    int quantity = 1,
    String? variantId,
    String paymentMethod = 'cash',
  }) async {
    try {
      final r = await dio.post(ApiConstants.BOOKINGS, data: {
        'type': type,
        'itemId': itemId,
        'quantity': quantity,
        'variantId': ?variantId,
        'paymentMethod': paymentMethod,
      });
      return r.statusCode == 200 || r.statusCode == 201;
    } catch (e) {
      logger.e('bookItem error', error: e);
      return false;
    }
  }
}