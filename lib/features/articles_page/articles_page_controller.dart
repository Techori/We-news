import 'package:get/get.dart';
import '../../core/global.dart' as glb;
import '../../models/news.dart';

class ArticlesPageController extends GetxController {
  // Observable variables
  final RxList<News> allNews = <News>[].obs;
  final RxList<News> filteredNews = <News>[].obs;
  final RxString selectedCategory = 'All'.obs;
  final RxString selectedSortBy = 'Newest'.obs;
  final Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  final RxInt currentTabIndex = 0.obs;

  // Categories
  final List<String> categories = [
    'All',
    'Local News',
    'District wise',
    'State wise',
    'National News',
    'International News',
    'Good News',
  ];

  // Sorting options
  final List<String> sortOptions = ['Newest', 'Oldest', 'Filter by Date'];

  @override
  void onInit() {
    super.onInit();
    _loadDummyNews();
    _applyFilters();
  }

  void _loadDummyNews() {
    allNews.value = glb.dummyNews;
  }

  void changeCategory(String category) {
    selectedCategory.value = category;
    _applyFilters();
  }

  void changeSortBy(String sortBy) {
    selectedSortBy.value = sortBy;
    _applyFilters();
  }

  void changeDate(DateTime? date) {
    selectedDate.value = date;
    _applyFilters();
  }

  void changeTab(int index) {
    currentTabIndex.value = index;
    if (index < categories.length) {
      changeCategory(categories[index]);
    }
  }

  void _applyFilters() {
    List<News> filtered = List.from(allNews);

    // Filter by category
    if (selectedCategory.value != 'All') {
      filtered =
          filtered
              .where((news) => news.category == selectedCategory.value)
              .toList();
    }

    // Filter by date if selected
    if (selectedDate.value != null) {
      filtered =
          filtered.where((news) {
            return news.publishedAt.year == selectedDate.value!.year &&
                news.publishedAt.month == selectedDate.value!.month &&
                news.publishedAt.day == selectedDate.value!.day;
          }).toList();
    }

    // Sort news
    switch (selectedSortBy.value) {
      case 'Newest':
        filtered.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
        break;
      case 'Oldest':
        filtered.sort((a, b) => a.publishedAt.compareTo(b.publishedAt));
        break;
      case 'Filter by Date':
        if (selectedDate.value != null) {
          // Already filtered by date above
        }
        break;
    }

    filteredNews.value = filtered;
  }

  void clearFilters() {
    selectedCategory.value = 'All';
    selectedSortBy.value = 'Newest';
    selectedDate.value = null;
    _applyFilters();
  }

  // Get news with ads inserted every 5 items
  List<dynamic> getNewsWithAds() {
    List<dynamic> result = [];
    for (int i = 0; i < filteredNews.length; i++) {
      result.add(filteredNews[i]);
      if ((i + 1) % 5 == 0 && i < filteredNews.length - 1) {
        result.add(_createAdItem());
      }
    }
    return result;
  }

  News _createAdItem() {
    return News(
      id: 'ad_${DateTime.now().millisecondsSinceEpoch}',
      title: 'Advertisement',
      description: 'Sponsored Content',
      imageUrl:
          'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=400&h=300&fit=crop',
      category: 'Advertisement',
      publishedAt: DateTime.now(),
      author: 'Sponsored',
      source: 'Ad Network',
      content: 'This is a sponsored advertisement space.',
      isAd: true,
    );
  }
}
