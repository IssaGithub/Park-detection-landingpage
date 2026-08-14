import 'package:flutter/material.dart';
import '../models/achievement.dart';
import '../themes/app_theme.dart';
import '../utils/icon_helper.dart';

class AchievementBadge extends StatelessWidget {
  final Achievement achievement;
  final double size;
  final bool showLabel;
  final VoidCallback? onTap;

  const AchievementBadge({
    super.key,
    required this.achievement,
    this.size = 80,
    this.showLabel = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isUnlocked = achievement.isUnlocked;
    
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              gradient: isUnlocked 
                  ? _getCategoryGradient(achievement.category)
                  : null,
              color: isUnlocked ? null : Colors.grey.shade300,
              shape: BoxShape.circle,
              boxShadow: isUnlocked 
                  ? [
                      BoxShadow(
                        color: _getCategoryColor(achievement.category)
                            .withValues(alpha: 0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ]
                  : null,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  IconHelper.getIcon(achievement.iconName),
                  color: isUnlocked ? Colors.white : Colors.grey.shade500,
                  size: size * 0.4,
                ),
                if (!isUnlocked)
                  Icon(
                    Icons.lock,
                    color: Colors.grey.shade600,
                    size: size * 0.25,
                  ),
              ],
            ),
          ),
          if (showLabel) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: size + 20,
              child: Text(
                achievement.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isUnlocked ? AppTheme.textDark : AppTheme.textLight,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  LinearGradient _getCategoryGradient(String category) {
    switch (category) {
      case 'balance':
        return AppTheme.primaryGradient;
      case 'activity':
        return AppTheme.successGradient;
      case 'sleep':
        return const LinearGradient(
          colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
        );
      case 'streak':
        return AppTheme.warningGradient;
      case 'special':
        return const LinearGradient(
          colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
        );
      default:
        return AppTheme.primaryGradient;
    }
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'balance':
        return AppTheme.primaryColor;
      case 'activity':
        return AppTheme.successColor;
      case 'sleep':
        return const Color(0xFF6C5CE7);
      case 'streak':
        return AppTheme.warningColor;
      case 'special':
        return const Color(0xFFFFD700);
      default:
        return AppTheme.primaryColor;
    }
  }
}

class AchievementDetailDialog extends StatelessWidget {
  final Achievement achievement;

  const AchievementDetailDialog({
    super.key,
    required this.achievement,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AchievementBadge(
              achievement: achievement,
              size: 100,
              showLabel: false,
            ),
            const SizedBox(height: 16),
            Text(
              achievement.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              achievement.description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textLight,
              ),
            ),
            const SizedBox(height: 16),
            if (achievement.isUnlocked && achievement.unlockedAt != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.successColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: AppTheme.successColor,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Freigeschaltet am ${_formatDate(achievement.unlockedAt!)}',
                      style: const TextStyle(
                        color: AppTheme.successColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              )
            else
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.textLight.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.lock,
                      color: AppTheme.textLight,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '+${achievement.requiredPoints} Punkte zum Freischalten',
                      style: const TextStyle(
                        color: AppTheme.textLight,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Schließen'),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}.${date.month}.${date.year}';
  }
}
