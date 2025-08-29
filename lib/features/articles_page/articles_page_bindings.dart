import 'package:get/get.dart';
import 'articles_page_controller.dart';

class ArticlesPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ArticlesPageController());
  }
}
