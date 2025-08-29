import 'package:get/get.dart';
import '../../core/global.dart' as glb;
import '../../models/news.dart';

class ArticlePageController extends GetxController {
  final Rx<News?> selectedNews = Rx<News?>(null);
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSelectedArticle();
  }

  void _loadSelectedArticle() {
    isLoading.value = true;

    // Find the selected article from the global dummy news
    final articleId = glb.selectedArticle.value;
    if (articleId.isNotEmpty) {
      final article = glb.dummyNews.firstWhere(
        (news) => news.id == articleId,
        orElse: () => glb.dummyNews.first,
      );
      selectedNews.value = article;
    }

    isLoading.value = false;
  }

  // Get content split by paragraphs
  List<String> get contentParagraphs {
    if (selectedNews.value == null) return [];
    final content = selectedNews.value!.content;
    // Split by double newlines or periods followed by space to create paragraphs
    return content
        .split(RegExp(r'\.\s+'))
        .where((paragraph) => paragraph.trim().isNotEmpty)
        .map((paragraph) => paragraph.trim() + '.')
        .toList();
  }
}
