import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mime/mime.dart';

import '../../constants/api_constants.dart';
import '../models/user_model.dart';
import 'base_provider.dart';

class UserProvider extends BaseProvider {
  /// PATCH /users/me  — update profile fields
  Future<UserModel> updateProfile({
    String? name,
    String? userName,
    String? phone,

  }) async {
    final body = <String, dynamic>{};
    if (name != null) body['name'] = name;
    if (userName != null) body['userName'] = userName;
    if (phone != null) body['phone'] = phone;


    final response = await dio.put(
      ApiConstants.USER_ME,
      data: {'data': body},
    );

    final userData = response.data['data'] ?? response.data;
    return UserModel.fromJson(Map<String, dynamic>.from(userData));
  }

  Future<void> updateSurfPreferences({String? skillLevel,
    double? waveMin,
    double? waveMax,
    double? windTolerance,}) async{
    final body = <String, dynamic>{};
    if (skillLevel != null) body['skillLevel'] = skillLevel;
    if (waveMin != null) body['waveMin'] = waveMin;
    if (waveMax != null) body['waveMax'] = waveMax;
    if (windTolerance != null) body['windTolerance'] = windTolerance;

    await dio.put(
      '${ApiConstants.USER_ME}/surf-preferences',
      data: {'data': body},
    );

  }


  Future<void> uploadUserAvatar(File file) async{
    final mimeType = lookupMimeType(file.path) ?? 'image/jpeg';
    final bytes = await file.readAsBytes();

    await dio.post(
      '${ApiConstants.USER_ME}/avatar',
      data: Stream.fromIterable([bytes]),
      options: Options(
        headers: {
          'Content-Type': mimeType,
          'Content-Length': bytes.length,
        },
      ),
    );

  }
}