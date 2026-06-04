import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waveclubs_flutter/app/constants/constant_colors.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:logger/logger.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../data/models/user_model.dart';
import '../../../data/providers/user_provider.dart';
import '../../../data/services/auth_service.dart';

class EditProfileController extends GetxController {
  final box = GetStorage();
  final UserProvider _userProvider = UserProvider();
  final AuthService authService = Get.find<AuthService>();

  // Form controllers
  late final TextEditingController nameCtrl;
  late final TextEditingController userNameCtrl;
  late final TextEditingController phoneCtrl;

  // Reactive state
  RxString selectedSkillLevel = 'beginner'.obs;
  RxDouble waveMin = 0.0.obs;
  RxDouble waveMax = 4.0.obs;
  RxDouble windTolerance = 20.0.obs;
  RxBool isSaving = false.obs;
  RxString errorMessage = ''.obs;

  // Dirty tracking — show save button only when something changed
  RxBool isDirty = false.obs;

  // Original values to compare against
  late String _origName;
  late String _origUserName;
  late String _origPhone;
  late String _origSkill;
  late double _origWaveMin;
  late double _origWaveMax;
  late double _origWindTolerance;
  final ImagePicker _picker = ImagePicker();
  Rxn<XFile> pickedImage = Rxn(null);

  final TextEditingController maxWidthController = TextEditingController();
  final TextEditingController maxHeightController = TextEditingController();
  final TextEditingController qualityController = TextEditingController();
  final TextEditingController limitController = TextEditingController();

  static const List<String> skillLevels = [
    'beginner',
    'intermediate',
    'advanced',
    'expert',
  ];

  @override
  void onInit() {
    super.onInit();
    _initFromUser(authService.currentUser.value);

    // Mark dirty on any text change
    nameCtrl.addListener(_checkDirty);
    userNameCtrl.addListener(_checkDirty);
    phoneCtrl.addListener(_checkDirty);
  }

  void _initFromUser(UserModel? u) {
    _origName = u?.name ?? '';
    _origUserName = u?.userName ?? '';
    _origPhone = u?.phone ?? '';
    _origSkill = u?.skillLevel?.toLowerCase() ?? 'beginner';
    _origWaveMin = u?.waveMin ?? 0.0;
    _origWaveMax = u?.waveMax ?? 4.0;
    _origWindTolerance = u?.windTolerance ?? 20.0;

    nameCtrl = TextEditingController(text: _origName);
    userNameCtrl = TextEditingController(text: _origUserName);
    phoneCtrl = TextEditingController(text: _origPhone);

    selectedSkillLevel.value = _origSkill;
    waveMin.value = _origWaveMin;
    waveMax.value = _origWaveMax;
    windTolerance.value = _origWindTolerance;
  }

  void _checkDirty() {
    isDirty.value =
        nameCtrl.text != _origName ||
        userNameCtrl.text != _origUserName ||
        phoneCtrl.text != _origPhone ||
        selectedSkillLevel.value != _origSkill ||
        waveMin.value != _origWaveMin ||
        waveMax.value != _origWaveMax ||
        windTolerance.value != _origWindTolerance;
  }

  void setSkillLevel(String level) {
    selectedSkillLevel.value = level;
    _checkDirty();
  }

  void setWaveMin(double v) {
    waveMin.value = v.clamp(0, waveMax.value - 0.5);
    _checkDirty();
  }

  void setWaveMax(double v) {
    waveMax.value = v.clamp(waveMin.value + 0.5, 20);
    _checkDirty();
  }

  void setWindTolerance(double v) {
    windTolerance.value = v;
    _checkDirty();
  }

  Future<void> saveProfile() async {
    if (!isDirty.value) return;

    errorMessage.value = '';
    isSaving.value = true;

    try {
      if (pickedImage.value != null) {
        await _userProvider.uploadUserAvatar(File(pickedImage.value!.path));
      }

      await _userProvider.updateSurfPreferences(
        skillLevel: selectedSkillLevel.value,
        waveMin: waveMin.value,
        waveMax: waveMax.value,
        windTolerance: windTolerance.value,
      );

      final updated = await _userProvider.updateProfile(
        name: nameCtrl.text.trim(),
        userName: userNameCtrl.text.trim(),
        phone: phoneCtrl.text.trim(),
      );

      // Persist locally
      authService.currentUser.value = updated;
      box.write('user_data', updated.toJson());

      // Reset dirty tracking
      _origName = updated.name ?? '';
      _origUserName = updated.userName ?? '';
      _origPhone = updated.phone ?? '';
      _origSkill = updated.skillLevel?.toLowerCase() ?? 'beginner';
      _origWaveMin = updated.waveMin ?? 0.0;
      _origWaveMax = updated.waveMax ?? 4.0;
      _origWindTolerance = updated.windTolerance ?? 20.0;
      isDirty.value = false;

      Get.back(result: updated);

      Get.snackbar(
        'Profile Updated',
        'Your changes have been saved.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.bgCard,
        colorText: AppColors.accentGreen,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      errorMessage.value = 'Failed to save changes. Please try again.';
    } finally {
      isSaving.value = false;
    }
  }

  Color skillColor(String level) {
    switch (level.toLowerCase()) {
      case 'beginner':
        return AppColors.accentBlue;
      case 'intermediate':
        return AppColors.accentAmber;
      case 'advanced':
        return AppColors.accentGreen;
      case 'expert':
        return AppColors.accentSoftRed;
      default:
        return AppColors.accentBlue;
    }
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    userNameCtrl.dispose();
    phoneCtrl.dispose();
    super.onClose();
  }

  Future<void> onImageButtonPressed(ImageSource source) async {
    var status = await Permission.camera.status;
    if (status == PermissionStatus.granted) {
      await pickImage(source);
    } else {
      final status = await Permission.camera.request();
      if (status.isGranted) {
        await pickImage(source);
      }
    }
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: source);
      pickedImage(pickedFile);
    } catch (e) {
      Logger().e(e);
    }
  }
}
