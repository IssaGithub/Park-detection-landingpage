import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../models/challenge.dart';
import '../themes/app_theme.dart';
import '../utils/icon_helper.dart';

class ChallengeCard extends StatelessWidget {
  final Challenge challenge;
  final VoidCallback? onComplete;
  final VoidCallback? onTap;

  const ChallengeCard({
    super.key,
    required this.challenge,
    this.onComplete,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isCompleted = challenge.isCompleted;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isCompleted 
              ? AppTheme.successColor.withValues(alpha: 0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: isCompleted 
              ? Border.all(color: AppTheme.successColor, width: 2)
              : null,
          boxShadow: isCompleted ? null : AppTheme.cardShadow,
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: isCompleted 
                    ? AppTheme.successGradient
                    : AppTheme.primaryGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                isCompleted 
                    ? Icons.check 
                    : IconHelper.getIcon(challenge.iconName),
                color: Colors.white,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          challenge.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: isCompleted 
                                ? AppTheme.successColor 
                                : AppTheme.textDark,
                            decoration: isCompleted 
                                ? TextDecoration.lineThrough 
                                : null,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star,
                              size: 14,
                              color: AppTheme.primaryColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '+${challenge.rewardPoints}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    challenge.description,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.textLight,
                    ),
                  ),
                  if (!isCompleted && challenge.targetValue > 1) ...[
                    const SizedBox(height: 8),
                    LinearPercentIndicator(
                      lineHeight: 8,
                      percent: challenge.progressPercentage / 100,
                      backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.2),
                      progressColor: AppTheme.primaryColor,
                      barRadius: const Radius.circular(4),
                      padding: EdgeInsets.zero,
                      trailing: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Text(
                          '${challenge.currentValue}/${challenge.targetValue}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.textLight,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (!isCompleted && challenge.targetValue == 1 && onComplete != null)
              IconButton(
                onPressed: onComplete,
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.successColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    color: AppTheme.successColor,
                    size: 20,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
