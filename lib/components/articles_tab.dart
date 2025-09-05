import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter/material.dart';
import 'package:inventory_app/core/components/unified_components.dart';
import 'package:inventory_app/core/design/design_tokens.dart';
import 'package:inventory_app/localization/S.dart';
import 'package:inventory_app/screens/article_add_screen.dart';
import 'package:inventory_app/services/session_manager.dart';
import 'package:provider/provider.dart';

import '../models/article.dart';
import '../services/db_helper.dart';

class ArticlesTab extends StatefulWidget {
  const ArticlesTab({super.key});

  @override
  State<ArticlesTab> createState() => _ArticlesTabState();
}

class _ArticlesTabState extends State<ArticlesTab> {
  late final session = Provider.of<SessionManager>(context, listen: false);
  List<Article> _articles = [];
  bool _loading = false;
  final int _pageSize = 20; // Reduced page size for better performance
  int _totalCount = 0;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _loadTotalCount();
    _fetchArticles(reset: true);
  }

  Future<void> _loadTotalCount() async {
    final count = await DBHelper().getArticlesCount(
      agentCode: session.user?.role == 'agent' ? session.user?.code : null,
    );
    setState(() {
      _totalCount = count;
    });
  }

  Future<void> _fetchArticles({bool reset = false}) async {
    if (_loading) return;

    setState(() {
      _loading = true;
    });

    try {
      if (reset) {
        _currentPage = 0;
      }

      final newArticles = await DBHelper().getArticles(
        agentCode: session.user?.role == 'agent' ? session.user?.code : null,
        limit: _pageSize,
        offset: _currentPage * _pageSize,
      );

      if (mounted) {
        setState(() {
          if (reset) {
            _articles = newArticles;
          } else {
            _articles.addAll(newArticles);
          }
          _currentPage++;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error loading articles: $e')));
      }
    }
  }

  void _goToAddScreen() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const ArticleAddScreen()))
        .then((_) {
          _loadTotalCount();
          _fetchArticles(reset: true);
        });
  }

  Color _getQuantityColor(int quantity) {
    if (quantity <= 5) return const Color(0xFFEF4444); // Red
    if (quantity <= 20) return const Color(0xFFF59E0B); // Orange
    return const Color(0xFF10B981); // Green
  }

  Widget _buildConditionChip(String condition) {
    Color color;
    IconData icon;

    switch (condition.toLowerCase()) {
      case 'new':
        color = const Color(0xFF10B981);
        icon = LucideIcons.star;
        break;
      case 'good':
        color = const Color(0xFF3B82F6);
        icon = LucideIcons.checkCircle;
        break;
      case 'working':
        color = const Color(0xFF8B5CF6);
        icon = LucideIcons.wrench;
        break;
      case 'needs repair':
        color = const Color(0xFFF59E0B);
        icon = LucideIcons.alertTriangle;
        break;
      case 'broken':
        color = const Color(0xFFEF4444);
        icon = LucideIcons.alertCircle;
        break;
      default:
        color = const Color(0xFF64748B);
        icon = LucideIcons.helpCircle;
    }

    return UnifiedComponents.statusChip(
      label: condition,
      color: color,
      icon: icon,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = S.of(context);
    return _loading
        ? const Center(child: CircularProgressIndicator())
        : _articles.isEmpty
        ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                t.noArticlesFound,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              FilledButton.icon(
                onPressed: _goToAddScreen,
                icon: const Icon(LucideIcons.plus),
                label: Text(t.addArticle),
              ),
            ],
          )
        : SingleChildScrollView(
            child: SizedBox(
              width: 800, // أو أي عرض تراه مناسب
              child: PaginatedDataTable(
                header: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    spacing: 8,
                    children: [
                      Text(
                        '${t.articles}: $_totalCount',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {
                          _fetchArticles(reset: true);
                        },
                        icon: const Icon(LucideIcons.refreshCw, size: 18),
                        label: Text(t.refresh),
                      ),
                      FilledButton.icon(
                        onPressed: _goToAddScreen,
                        icon: const Icon(LucideIcons.plus, size: 18),
                        label: Text(t.addArticle),
                      ),
                    ],
                  ),
                ),
                rowsPerPage: _pageSize,
                columns: const [
                  DataColumn(label: Text('Code')),
                  DataColumn(label: Text('Name')),
                  DataColumn(label: Text('Quantity')),
                  DataColumn(label: Text('Condition')),
                  DataColumn(label: Text('Category')),
                  DataColumn(label: Text('Location')),
                ],
                source: _ArticleDataSource(_articles, context, _getQuantityColor, _buildConditionChip),
              ),
            ),
          );
  }
}

class _ArticleDataSource extends DataTableSource {
  final List<Article> articles;
  final BuildContext context;
  final Color Function(int) getQuantityColor;
  final Widget Function(String) buildConditionChip;

  _ArticleDataSource(this.articles, this.context, this.getQuantityColor, this.buildConditionChip);

  @override
  DataRow getRow(int index) {
    final article = articles[index];
    return DataRow.byIndex(
      index: index,
      cells: [
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              article.code,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        DataCell(
          Text(
            article.name,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: getQuantityColor(article.quantity).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              article.quantity.toString(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: getQuantityColor(article.quantity),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        DataCell(buildConditionChip(article.condition ?? 'Unknown')),
        DataCell(
          Text(
            article.category ?? '-',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        DataCell(
          Text(
            article.location ?? '-',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => articles.length;

  @override
  int get selectedRowCount => 0;
}
