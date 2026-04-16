import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/news_provider.dart';
import '../model/news_model.dart';
import 'DetailScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<NewsProvider>().fetchNews());
  }

  @override
  Widget build(BuildContext context) {
    final newsProvider = context.watch<NewsProvider>();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 1. SliverAppBar kiểu Tạp chí
          SliverAppBar(
            expandedHeight: 120,
            floating: true,
            backgroundColor: Colors.white,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              title: Text(
                'THE JOURNAL',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w900,
                  fontSize: 24,
                  letterSpacing: 4,
                ),
              ),
              centerTitle: true,
            ),
          ),

          // 2. Thanh tìm kiếm tối giản
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => newsProvider.searchNews(value),
                decoration: InputDecoration(
                  hintText: 'Tìm kiếm theo tiêu đề...',
                  hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, size: 20),
                  filled: true,
                  fillColor: const Color(0xFFF5F5F5),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),

          // 3. Danh sách nội dung
          if (newsProvider.isLoading)
            const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            )
          else if (newsProvider.error != null)
            SliverFillRemaining(
              child: Center(child: Text(newsProvider.error!)),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final news = newsProvider.newsList[index];
                    return _buildModernArticleCard(context, news, newsProvider);
                  },
                  childCount: newsProvider.newsList.length,
                ),
              ),
            ),
          
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  Widget _buildModernArticleCard(BuildContext context, News news, NewsProvider provider) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ArticleDetailPage(news: news)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh full width với bo góc nhẹ
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.network(news.imageUrl, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 16),
            // Category & Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'PHÂN TÍCH'.toUpperCase(),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                Text(
                  news.date,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Tiêu đề font Serif mạnh mẽ
            Text(
              news.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                fontFamily: 'serif',
                height: 1.2,
              ),
            ),
            const SizedBox(height: 12),
            // Nội dung tóm tắt
            Text(
              news.body,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black.withOpacity(0.6),
                height: 1.6,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 16),
            // Nút tương tác tối giản
            Row(
              children: [
                const Text(
                  'ĐỌC CHI TIẾT',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    decoration: TextDecoration.underline,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => provider.toggleFavorite(news),
                  icon: Icon(
                    provider.isFavorite(news) ? Icons.bookmark : Icons.bookmark_border,
                    size: 20,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(thickness: 0.5),
          ],
        ),
      ),
    );
  }
}
