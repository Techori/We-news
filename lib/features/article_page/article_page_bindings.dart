import 'package:get/get.dart';
import 'article_page_controller.dart';

class ArticlePageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ArticlePageController());
  }
}
