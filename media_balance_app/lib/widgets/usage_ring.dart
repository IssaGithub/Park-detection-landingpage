import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../themes/app_theme.dart';

class UsageRing extends StatelessWidget {
  final int usedMinutes;
  final int goalMinutes;
  final double size;
  final bool showLabel;

  const UsageRing({
    super.key,
    required this.usedMinutes,
    required this.goalMinutes,
    this.size = 200,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = goalMinutes > 0 
        ? (usedMinutes / goalMinutes).clamp(0.0, 1.0) 
        : 0.0;
    
    final isOverLimit = usedMinutes > goalMinutes;
    final remainingMinutes = (goalMinutes - usedMinutes).clamp(0, goalMinutes);

    Color progressColor;
    if (percentage < 0.5) {
      progressColor = AppTheme.successColor;
    } else if (percentage < 0.8) {
      progressColor = AppTheme.warningColor;
    } else {
      progressColor = AppTheme.accentColor;
    }

    return CircularPercentIndicator(
      radius: size / 2,
      lineWidth: size / 10,
      percent: percentage,
      center: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _formatTime(usedMinutes),
            style: TextStyle(
              fontSize: size / 6,
              fontWeight: FontWeight.bold,
              color: isOverLimit ? AppTheme.accentColor : AppTheme.textDark,
            ),
          ),
          if (showLabel) ...[
            const SizedBox(height: 4),
            Text(
              isOverLimit 
                  ? 'Über dem Limit!' 
                  : 'noch ${_formatTime(remainingMinutes)}',
              style: TextStyle(
                fontSize: size / 14,
                color: isOverLimit ? AppTheme.accentColor : AppTheme.textLight,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: progressColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Ziel: ${_formatTime(goalMinutes)}',
                style: TextStyle(
                  fontSize: size / 16,
                  fontWeight: FontWeight.w500,
                  color: progressColor,
                ),
              ),
            ),
          ],
        ],
      ),
      progressColor: progressColor,
      backgroundColor: progressColor.withValues(alpha: 0.2),
      circularStrokeCap: CircularStrokeCap.round,
      animation: true,
      animationDuration: 1200,
    );
  }

  String _formatTime(int minutes) {
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (hours > 0) {
      return '${hours}h ${mins}m';
    }
    return '${mins}m';
  }
}
