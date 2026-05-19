import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../controllers/explore_chat_controller.dart';
import '../../../data/services/explore_chat_service.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.put<ExploreChatService>(ExploreChatService(), permanent: true);
    Get.lazyPut<ExploreChatController>(() => ExploreChatController());
  }
}
