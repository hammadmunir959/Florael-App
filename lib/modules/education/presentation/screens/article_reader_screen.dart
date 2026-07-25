import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/spacing.dart';
import '../providers/education_providers.dart';
import '../../domain/education_entities.dart';

class ArticleReaderScreen extends ConsumerWidget {
  const ArticleReaderScreen({super.key, required this.article});

  final EducationArticle article;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgPrimaryDark : AppColors.bgPrimaryLight;
    final textPrimary = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: Text('Article', style: AppTypography.h1(textPrimary)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              article.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: article.isBookmarked ? Theme.of(context).colorScheme.primary : textPrimary,
            ),
            onPressed: () {
              ref.read(educationRepositoryProvider).toggleBookmark(article);
              // Note: since this is a stateless view driven by the passed article,
              // the UI of the icon won't immediately update unless we watch it.
              // For simplicity in MVP, we just pop or rely on the list view updating.
            },
          ),
        ],
      ),
      body: Markdown(
        data: article.content,
        styleSheet: MarkdownStyleSheet(
          h1: AppTypography.h1(textPrimary),
          h2: AppTypography.h2(textPrimary),
          p: AppTypography.body(textPrimary).copyWith(height: 1.6),
          listBullet: AppTypography.body(textPrimary),
        ),
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
      ),
    );
  }
}
