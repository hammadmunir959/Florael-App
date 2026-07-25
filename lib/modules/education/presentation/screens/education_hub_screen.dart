import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

import '../providers/education_providers.dart';
import '../../domain/education_entities.dart';
import 'article_reader_screen.dart';

class EducationHubScreen extends ConsumerStatefulWidget {
  const EducationHubScreen({super.key});

  @override
  ConsumerState<EducationHubScreen> createState() => _EducationHubScreenState();
}

class _EducationHubScreenState extends ConsumerState<EducationHubScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'All';
  final List<String> _categories = ['All', 'Health', 'Diet', 'Relationship', 'Wellness'];

  @override
  Widget build(BuildContext context) {
    ref.watch(educationContentInitializationProvider);
    final articlesAsync = ref.watch(articleListProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;


    return Scaffold(
      backgroundColor: Colors.transparent,
      body: articlesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (articles) {
          // Filter by category and search query
          var filteredArticles = articles;
          
          if (_selectedCategory != 'All') {
            filteredArticles = filteredArticles.where((a) => a.category.toLowerCase() == _selectedCategory.toLowerCase()).toList();
          }
          
          if (_searchQuery.isNotEmpty) {
            final query = _searchQuery.toLowerCase();
            filteredArticles = filteredArticles.where((a) => a.title.toLowerCase().contains(query) || a.content.toLowerCase().contains(query)).toList();
          }

          final featuredArticle = articles.isNotEmpty ? articles.first : null;
          final isSearching = _searchQuery.isNotEmpty;

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 80, 16, 16), // Push below transparent app bar
                  child: Container(
                    decoration: BoxDecoration(
                      color: surfaceColor.withAlpha(200),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight),
                      boxShadow: [
                        BoxShadow(
                          color: isDark ? Colors.black26 : Colors.pinkAccent.withAlpha(20),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      onChanged: (val) {
                        setState(() {
                          _searchQuery = val;
                        });
                      },
                      style: TextStyle(color: textPrimary),
                      decoration: InputDecoration(
                        hintText: 'Search articles, topics...',
                        hintStyle: TextStyle(color: textPrimary.withAlpha(120)),
                        prefixIcon: Icon(Icons.search, color: textPrimary.withAlpha(150)),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      ),
                    ),
                  ),
                ),
              ),

              // Categories List
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 60,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final category = _categories[index];
                      final isSelected = _selectedCategory == category;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(
                            category,
                            style: TextStyle(
                              color: isSelected ? Colors.white : textPrimary.withAlpha(180),
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                              letterSpacing: 0.5,
                            ),
                          ),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) setState(() => _selectedCategory = category);
                          },
                          selectedColor: isDark ? Colors.pinkAccent.shade200 : Colors.pinkAccent,
                          backgroundColor: surfaceColor.withAlpha(180),
                          elevation: isSelected ? 4 : 0,
                          pressElevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                            side: BorderSide(
                              color: isSelected 
                                  ? Colors.transparent 
                                  : (isDark ? AppColors.borderSubtleDark : AppColors.borderSubtleLight),
                            ),
                          ),
                          showCheckmark: false,
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Featured Hero Card
              if (featuredArticle != null && _selectedCategory == 'All' && !isSearching)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => ArticleReaderScreen(article: featuredArticle)));
                      },
                      child: Container(
                        height: 220,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFff7e5f), Color(0xFFfeb47b)], // Premium warm gradient
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.pinkAccent.withValues(alpha: 0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            )
                          ],
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              top: 16,
                              right: 16,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                  color: Colors.white24,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.play_arrow, color: Colors.white),
                              ),
                            ),
                            Positioned(
                              bottom: 24,
                              left: 20,
                              right: 20,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      featuredArticle.category.toUpperCase(),
                                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    featuredArticle.title,
                                    style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, height: 1.2),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '${featuredArticle.readingTimeMinutes} min read',
                                    style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

              // Subtitle
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Text(
                    isSearching ? 'Search Results' : 'More Articles',
                    style: AppTypography.h2(textPrimary).copyWith(fontSize: 20),
                  ),
                ),
              ),

              // Article List
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return _ArticleRowItem(article: filteredArticles[index]);
                  },
                  childCount: filteredArticles.length,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 32)),
            ],
          );
        },
      ),
    );
  }
}

class _ArticleRowItem extends StatelessWidget {
  const _ArticleRowItem({required this.article});

  final EducationArticle article;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? AppColors.bgSurfaceDark : AppColors.bgSurfaceLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ArticleReaderScreen(article: article)));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isDark ? Colors.white12 : Colors.black12),
              ),
              child: Icon(
                _getCategoryIcon(article.category),
                color: Colors.pinkAccent.withValues(alpha: 0.7),
                size: 32,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title,
                    style: AppTypography.h2(textPrimary).copyWith(fontSize: 16),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        article.category.toUpperCase(),
                        style: const TextStyle(color: Colors.pinkAccent, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '• ${article.readingTimeMinutes} min read',
                        style: TextStyle(color: isDark ? Colors.white54 : Colors.black54, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.bookmark_border, color: isDark ? Colors.white38 : Colors.black38),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'diet':
        return Icons.restaurant;
      case 'health':
        return Icons.favorite;
      case 'wellness':
        return Icons.spa;
      case 'relationship':
        return Icons.people;
      default:
        return Icons.article;
    }
  }
}
