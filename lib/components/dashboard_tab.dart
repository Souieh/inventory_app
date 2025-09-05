import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:inventory_app/components/piechart_articles.dart';
import 'package:inventory_app/core/components/unified_components.dart';
import 'package:inventory_app/core/design/design_tokens.dart';
import 'package:inventory_app/localization/S.dart';
import 'package:inventory_app/services/db_helper.dart';
import 'package:inventory_app/services/session_manager.dart';
import 'package:provider/provider.dart';

class DashboardTab extends StatefulWidget {
  final TabController tabController;

  const DashboardTab({super.key, required this.tabController});

  @override
  State<DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<DashboardTab> {
  late final session = Provider.of<SessionManager>(context, listen: false);
  int _articleCount = 0;
  int _locationCount = 0;
  int _agentCount = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    try {
      final articleCount = await DBHelper().getArticlesCount(
        agentCode: session.user?.role == 'agent' ? session.user?.code : null,
      );
      final locationCount = await DBHelper().getLocationsCount(
        agentCode: session.user?.role == 'agent' ? session.user?.code : null,
      );
      final agentCount = await DBHelper().getUsersCount(role: 'agent');

      if (mounted) {
        setState(() {
          _articleCount = articleCount;
          _locationCount = locationCount;
          _agentCount = agentCount;
          _loading = false;
        });
      }
    } catch (e) {
      setState(() => _loading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to load dashboard data: $e")),
        );
      }
    }
  }

  Widget _buildCard({
    required IconData icon,
    required String title,
    required int count,
    required VoidCallback onTap,
    Color? iconColor,
    Color? backgroundColor,
  }) {
    return UnifiedComponents.standardCard(
      onTap: onTap,
      backgroundColor: backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(DesignTokens.space2),
                decoration: BoxDecoration(
                  color: (iconColor ?? Theme.of(context).colorScheme.primary)
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: iconColor ?? Theme.of(context).colorScheme.primary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: DesignTokens.space2,
                  vertical: DesignTokens.space1,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
                ),
                child: Text(
                  '+12%',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          UnifiedComponents.sectionSpacing(),
          Text(
            '$count',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: DesignTokens.space1),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = S.of(context);
    return _loading
        ? const Center(child: CircularProgressIndicator())
        : SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(DesignTokens.space2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: DesignTokens.space3,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Flexible(
                    fit: FlexFit.loose,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: _buildCard(
                            icon: LucideIcons.mapPin,
                            title: t.locations,
                            count: _locationCount,
                            onTap: () => widget.tabController.animateTo(2),
                            iconColor: const Color(0xFF10B981),
                            backgroundColor: const Color(0xFF10B981),
                          ),
                        ),
                        if (session.isAdmin)
                          Expanded(
                            child: _buildCard(
                              icon: LucideIcons.users,
                              title: t.agents,
                              count: _agentCount,
                              onTap: () => widget.tabController.animateTo(3),
                              iconColor: const Color(0xFF8B5CF6),
                              backgroundColor: const Color(0xFF8B5CF6),
                            ),
                          ),
                      ],
                    ),
                  ),
                  _buildCard(
                    icon: LucideIcons.fileText,
                    title: t.articles,
                    count: _articleCount,
                    onTap: () => widget.tabController.animateTo(1),
                    iconColor: const Color(0xFFF59E0B),
                    backgroundColor: const Color(0xFFF59E0B),
                  ),
                  PieChartArticles(),
                ],
              ),
            ),
          );
  }
}
