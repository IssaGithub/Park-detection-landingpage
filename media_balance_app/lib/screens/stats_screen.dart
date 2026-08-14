import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../themes/app_theme.dart';
import '../widgets/weekly_chart.dart';
import '../widgets/stat_card.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        final stats = provider.getStatistics();
        final weeklyRecords = provider.getWeeklyRecords();
        final profile = provider.profile;

        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 24),
                    WeeklyChart(
                      records: weeklyRecords,
                      goalMinutes: profile.dailyGoalMinutes,
                    ),
                    const SizedBox(height: 24),
                    _buildWeeklyOverview(stats),
                    const SizedBox(height: 24),
                    _buildDetailedStats(stats),
                    const SizedBox(height: 24),
                    _buildStreakCard(stats),
                    const SizedBox(height: 24),
                    _buildTipsSection(stats),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Statistiken',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Dein Fortschritt auf einen Blick',
          style: TextStyle(
            fontSize: 14,
            color: AppTheme.textLight,
          ),
        ),
      ],
    );
  }

  Widget _buildWeeklyOverview(Map<String, dynamic> stats) {
    final avgMinutes = (stats['weeklyAverage'] as num).toInt();
    final hours = avgMinutes ~/ 60;
    final mins = avgMinutes % 60;
    
    return Row(
      children: [
        Expanded(
          child: StatCard(
            title: 'Durchschnitt/Tag',
            value: hours > 0 ? '${hours}h ${mins}m' : '${mins}m',
            icon: Icons.timer,
            color: AppTheme.screenColor,
            subtitle: 'Diese Woche',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            title: 'Ziele erreicht',
            value: '${stats['weeklyGoalDays']}/7',
            icon: Icons.flag,
            color: AppTheme.successColor,
            subtitle: 'Diese Woche',
          ),
        ),
      ],
    );
  }

  Widget _buildDetailedStats(Map<String, dynamic> stats) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Aktivitäten diese Woche',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildStatRow(
            'Bewegung',
            '${stats['weeklyActivityMinutes']} min',
            Icons.directions_run,
            AppTheme.activityColor,
            stats['weeklyActivityMinutes'] >= 150,
          ),
          const SizedBox(height: 12),
          _buildStatRow(
            'Zeit draußen',
            '${stats['weeklyOutdoorMinutes']} min',
            Icons.park,
            AppTheme.outdoorColor,
            stats['weeklyOutdoorMinutes'] >= 300,
          ),
          const SizedBox(height: 12),
          _buildStatRow(
            'Ziele diesen Monat',
            '${stats['monthlyGoalDays']} Tage',
            Icons.calendar_month,
            AppTheme.primaryColor,
            stats['monthlyGoalDays'] >= 20,
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String title, String value, IconData icon, Color color, bool isGood) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.textLight,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: isGood 
                ? AppTheme.successColor.withValues(alpha: 0.1)
                : AppTheme.warningColor.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            isGood ? Icons.check : Icons.trending_up,
            color: isGood ? AppTheme.successColor : AppTheme.warningColor,
            size: 20,
          ),
        ),
      ],
    );
  }

  Widget _buildStreakCard(Map<String, dynamic> stats) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppTheme.warningGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.warningColor.withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.local_fire_department,
                size: 48,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Aktuelle Strähne',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                Text(
                  '${stats['currentStreak']} Tage',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Längste Strähne: ${stats['longestStreak']} Tage',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipsSection(Map<String, dynamic> stats) {
    final tips = _generateTips(stats);
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.lightbulb,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Tipps für dich',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...tips.map((tip) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 2),
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppTheme.secondaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    tip,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textDark,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  List<String> _generateTips(Map<String, dynamic> stats) {
    final tips = <String>[];
    
    if (stats['weeklyActivityMinutes'] < 150) {
      tips.add('Versuche jeden Tag mindestens 30 Minuten aktiv zu sein - das macht nicht nur fit, sondern auch glücklich!');
    }
    
    if (stats['weeklyOutdoorMinutes'] < 300) {
      tips.add('Zeit draußen hilft deinen Augen sich zu erholen. Versuch jeden Tag mindestens 1 Stunde draußen zu sein!');
    }
    
    if (stats['currentStreak'] >= 3) {
      tips.add('Toll! Du bist schon ${stats['currentStreak']} Tage dabei. Weiter so!');
    }
    
    if (stats['weeklyGoalDays'] < 5) {
      tips.add('Tipp: Plane feste Zeiten für Medien ein, dann fällt es leichter, das Ziel zu erreichen.');
    }
    
    if (tips.isEmpty) {
      tips.add('Du machst das super! Bleib dran und sammle weiter Punkte.');
    }
    
    return tips;
  }
}
