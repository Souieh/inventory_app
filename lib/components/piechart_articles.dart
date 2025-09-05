import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:inventory_app/core/components/unified_components.dart';
import 'package:inventory_app/localization/S.dart';
import 'package:inventory_app/services/db_helper.dart';
import 'package:inventory_app/services/session_manager.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:provider/provider.dart';

enum LegendShape { circle, rectangle }

class PieChartArticles extends StatefulWidget {
  const PieChartArticles({super.key});

  @override
  PieChartArticlesState createState() => PieChartArticlesState();
}

class PieChartArticlesState extends State<PieChartArticles> {
  late final session = Provider.of<SessionManager>(context, listen: false);
      var _counts = <String, double>{
    'New': 0,
    'Good': 0,
    'Working': 0,
    'Needs Repair': 0,
    'Broken': 0,
    'Unknown': 0,
  };

  final colorList = <Color>[
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.amber,
    Colors.red,
    Colors.grey,
  ];

  Future<void> getConditionCounts() async {
    try {
      // Use a more efficient query to get condition counts directly from database
      final db = await DBHelper().database;
      final agentCode = session.user?.role == 'agent' ? session.user?.code : null;
      
      String whereClause = '';
      final List<dynamic> whereArgs = [];
      if (agentCode != null) {
        whereClause = 'WHERE agentCode = ?';
        whereArgs.add(agentCode);
      }
      
      final result = await db.rawQuery('''
        SELECT condition, COUNT(*) as count 
        FROM articles 
        $whereClause
        GROUP BY condition
      ''', whereArgs);
      
      final counts = <String, double>{
        'New': 0,
        'Good': 0,
        'Working': 0,
        'Needs Repair': 0,
        'Broken': 0,
        'Unknown': 0,
      };

      for (final row in result) {
        final condition = row['condition'] as String?;
        final count = row['count'] as int;
        if (condition != null && counts.containsKey(condition)) {
          counts[condition] = count.toDouble();
        } else {
          counts['Unknown'] = counts['Unknown']! + count;
        }
      }
      
      if (mounted) {
        setState(() {
          _counts = counts;
        });
      }
    } catch (e) {
      // Handle error gracefully
      if (mounted) {
        setState(() {
          _counts = {
            'New': 0,
            'Good': 0,
            'Working': 0,
            'Needs Repair': 0,
            'Broken': 0,
            'Unknown': 0,
          };
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    getConditionCounts();
  }

  @override
  Widget build(BuildContext context) {
    final t = S.of(context);
    
    return UnifiedComponents.standardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UnifiedComponents.sectionHeader(
            context: context,
            title: t.articlesStatus,
            icon: LucideIcons.pieChart,
          ),
          UnifiedComponents.sectionSpacing(),
          Center(
            child: PieChart(
              dataMap: _counts,
              animationDuration: const Duration(milliseconds: 1200),
              chartRadius: math.min(MediaQuery.of(context).size.width / 3.2, 200),
              colorList: colorList,
              emptyColor: Colors.grey,
              emptyColorGradient: const [Color(0xff6c5ce7), Colors.blue],
              baseChartColor: Colors.transparent,
              chartType: ChartType.ring,
              ringStrokeWidth: 24,
              legendOptions: const LegendOptions(
                showLegends: true,
                legendPosition: LegendPosition.bottom,
                legendTextStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                legendShape: BoxShape.circle,
              ),
              chartValuesOptions: const ChartValuesOptions(
                showChartValueBackground: true,
                showChartValues: true,
                showChartValuesInPercentage: true,
                showChartValuesOutside: false,
                decimalPlaces: 0,
                chartValueStyle: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}