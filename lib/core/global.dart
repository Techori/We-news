import 'package:get/get.dart';
import 'package:parichay/models/wallet.dart';

import '../models/news.dart';

Rx<Wallet> wallet =
    Wallet("walletId", "userId", 25000.0, DateTime.now(), []).obs;

RxString userName = "Jhon Doe".obs;
RxString userEmail = "jhon@example.com".obs;
RxDouble earningToday = 1002.0.obs;
RxDouble earningWeek = 7014.0.obs;
RxDouble earningMonthly = 30060.0.obs;
RxString profileUrl =
    "https://d3qsmzzpeeacu6.cloudfront.net/s3fs-public/media/balfour/pictureday-mobile-banner.png"
        .obs;
List<News> dummyNews = [
  // Local News
  News(
    id: '1',
    title: 'Local Community Garden Opens in Downtown',
    description:
        'A new community garden has opened in the heart of downtown, providing fresh produce and a green space for residents.',
    imageUrl:
        'https://images.unsplash.com/photo-1464226184884-fa280b87c399?w=400&h=300&fit=crop',
    category: 'Local News',
    publishedAt: DateTime.now().subtract(Duration(hours: 2)),
    author: 'Sarah Johnson',
    source: 'Local Daily',
    content:
        'The community garden features 20 raised beds, a composting area, and educational workshops for all ages.',
  ),
  News(
    id: '2',
    title: 'New Library Branch to Open Next Month',
    description:
        'Construction is complete on the new library branch, which will serve the growing northern district.',
    imageUrl:
        'https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=400&h=300&fit=crop',
    category: 'Local News',
    publishedAt: DateTime.now().subtract(Duration(hours: 4)),
    author: 'Mike Chen',
    source: 'City News',
    content:
        'The new library will feature modern study spaces, a children\'s reading room, and digital learning centers.',
  ),

  // District wise
  News(
    id: '3',
    title: 'District Schools Achieve Excellence Awards',
    description:
        'Three schools in the district have received state excellence awards for academic performance.',
    imageUrl:
        'https://images.unsplash.com/photo-1523050854058-8df90110c9d1?w=400&h=300&fit=crop',
    category: 'District wise',
    publishedAt: DateTime.now().subtract(Duration(hours: 6)),
    author: 'Emily Rodriguez',
    source: 'Education Weekly',
    content:
        'The schools showed significant improvement in math and science scores over the past academic year.',
  ),
  News(
    id: '4',
    title: 'District Hospital Expansion Project Approved',
    description:
        'The district hospital expansion project has been approved, adding 50 new beds and emergency facilities.',
    imageUrl:
        'https://images.unsplash.com/photo-1586773860418-d37222d8fce3?w=400&h=300&fit=crop',
    category: 'District wise',
    publishedAt: DateTime.now().subtract(Duration(hours: 8)),
    author: 'Dr. James Wilson',
    source: 'Health News',
    content:
        'The expansion will include a new emergency department, intensive care unit, and specialized treatment centers.',
  ),

  // State wise
  News(
    id: '5',
    title: 'State Government Announces New Economic Development Plan',
    description:
        'The state government has unveiled a comprehensive economic development plan focusing on technology and renewable energy.',
    imageUrl:
        'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=400&h=300&fit=crop',
    category: 'State wise',
    publishedAt: DateTime.now().subtract(Duration(hours: 10)),
    author: 'Governor\'s Office',
    source: 'State Press',
    content:
        'The plan includes tax incentives for green technology companies and funding for renewable energy infrastructure.',
  ),
  News(
    id: '6',
    title: 'State Universities Partner for Research Initiative',
    description:
        'Five state universities have formed a partnership to conduct groundbreaking research in artificial intelligence.',
    imageUrl:
        'https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=400&h=300&fit=crop',
    category: 'State wise',
    publishedAt: DateTime.now().subtract(Duration(hours: 12)),
    author: 'University Consortium',
    source: 'Academic Times',
    content:
        'The partnership will focus on developing AI solutions for healthcare, transportation, and environmental challenges.',
  ),

  // National News
  News(
    id: '7',
    title: 'National Infrastructure Bill Passes Congress',
    description:
        'A landmark infrastructure bill has passed Congress, allocating billions for roads, bridges, and broadband.',
    imageUrl:
        'https://images.unsplash.com/photo-1541888946425-d81bb19240f5?w=400&h=300&fit=crop',
    category: 'National News',
    publishedAt: DateTime.now().subtract(Duration(hours: 14)),
    author: 'Washington Bureau',
    source: 'National Daily',
    content:
        'The bill includes funding for electric vehicle charging stations, renewable energy projects, and public transportation.',
  ),
  News(
    id: '8',
    title: 'New National Park Established in Western Region',
    description:
        'A new national park has been established, protecting over 100,000 acres of pristine wilderness.',
    imageUrl:
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&h=300&fit=crop',
    category: 'National News',
    publishedAt: DateTime.now().subtract(Duration(hours: 16)),
    author: 'Environmental Desk',
    source: 'Nature Today',
    content:
        'The park features diverse ecosystems, rare wildlife species, and opportunities for outdoor recreation and education.',
  ),

  // International News
  News(
    id: '9',
    title: 'Global Climate Summit Reaches Historic Agreement',
    description:
        'World leaders have reached a historic agreement on climate action at the annual global summit.',
    imageUrl:
        'https://images.unsplash.com/photo-1569163139394-de4e4c0b1b1c?w=400&h=300&fit=crop',
    category: 'International News',
    publishedAt: DateTime.now().subtract(Duration(hours: 18)),
    author: 'International Bureau',
    source: 'Global News',
    content:
        'The agreement includes commitments to reduce carbon emissions and increase renewable energy adoption worldwide.',
  ),
  News(
    id: '10',
    title: 'International Space Station Celebrates 25 Years',
    description:
        'The International Space Station marks 25 years of continuous human presence in space.',
    imageUrl:
        'https://images.unsplash.com/photo-1446776811953-b23d0bd63bc8?w=400&h=300&fit=crop',
    category: 'International News',
    publishedAt: DateTime.now().subtract(Duration(hours: 20)),
    author: 'Space Correspondent',
    source: 'Science Daily',
    content:
        'The ISS has hosted over 250 astronauts from 20 countries and conducted thousands of scientific experiments.',
  ),

  // Good News
  News(
    id: '11',
    title: 'Community Raises \$100,000 for Local Family',
    description:
        'A local community has raised over \$100,000 to help a family rebuild their home after a devastating fire.',
    imageUrl:
        'https://images.unsplash.com/photo-1559027615-cd4628902d4a?w=400&h=300&fit=crop',
    category: 'Good News',
    publishedAt: DateTime.now().subtract(Duration(hours: 22)),
    author: 'Community Reporter',
    source: 'Good News Network',
    content:
        'The fundraising effort brought together neighbors, local businesses, and organizations to support the family in need.',
  ),
  News(
    id: '12',
    title: 'Teenager Develops App to Help Elderly',
    description:
        'A 16-year-old student has developed a mobile app to help elderly people stay connected with their families.',
    imageUrl:
        'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=400&h=300&fit=crop',
    category: 'Good News',
    publishedAt: DateTime.now().subtract(Duration(hours: 24)),
    author: 'Tech Reporter',
    source: 'Innovation Weekly',
    content:
        'The app features simple navigation, large text options, and emergency contact features designed specifically for seniors.',
  ),
];
RxString selectedArticle = "".obs;
RxBool isSubscription = false.obs;
