import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';
import '../providers/app_provider.dart';
import '../themes/app_theme.dart';
import '../widgets/usage_ring.dart';
import '../widgets/stat_card.dart';
import '../widgets/challenge_card.dart';
import '../utils/icon_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        final profile = provider.profile;
        final todayRecord = provider.todayRecord;
        final challenges = provider.activeChallenges.take(3).toList();

        return Stack(
          children: [
            CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(profile.name, profile.avatarId, profile.level),
                        const SizedBox(height: 24),
                        _buildMainCard(provider, todayRecord),
                        const SizedBox(height: 24),
                        _buildQuickStats(provider),
                        const SizedBox(height: 24),
                        _buildActivityTracking(provider),
                        const SizedBox(height: 24),
                        _buildChallengesSection(provider, challenges),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: false,
                colors: const [
                  AppTheme.primaryColor,
                  AppTheme.secondaryColor,
                  AppTheme.warningColor,
                  AppTheme.successColor,
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader(String name, String avatarId, int level) {
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            gradient: AppTheme.primaryGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryColor.withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Text(
              IconHelper.getAvatarEmoji(avatarId),
              style: const TextStyle(fontSize: 28),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hallo, $name!',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  const Icon(
                    Icons.military_tech,
                    size: 16,
                    color: AppTheme.warningColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Level $level',
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textLight,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: AppTheme.cardShadow,
            ),
            child: const Icon(
              Icons.notifications_outlined,
              color: AppTheme.textDark,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMainCard(AppProvider provider, todayRecord) {
    final isUnderLimit = todayRecord.isUnderLimit;
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: isUnderLimit ? AppTheme.primaryGradient : AppTheme.dangerGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: (isUnderLimit ? AppTheme.primaryColor : AppTheme.accentColor)
                .withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isUnderLimit 
                          ? 'Super gemacht!' 
                          : 'Zeit für eine Pause!',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isUnderLimit
                          ? 'Du bist auf einem guten Weg'
                          : 'Lass uns etwas anderes machen',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                isUnderLimit ? Icons.sentiment_very_satisfied : Icons.sentiment_neutral,
                size: 48,
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: UsageRing(
              usedMinutes: todayRecord.usedMinutes,
              goalMinutes: todayRecord.goalMinutes,
              size: 180,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  provider.timerRunning ? 'Stoppen' : 'Medienzeit starten',
                  provider.timerRunning ? Icons.stop : Icons.play_arrow,
                  () {
                    if (provider.timerRunning) {
                      provider.stopTimer();
                    } else {
                      provider.startTimer();
                    }
                  },
                  isActive: provider.timerRunning,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionButton(
                  'Zeit eintragen',
                  Icons.add,
                  () => _showAddTimeDialog(context, provider),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, VoidCallback onTap, {bool isActive = false}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            decoration: BoxDecoration(
              color: isActive 
                  ? Colors.white.withValues(alpha: 0.3 + (_pulseController.value * 0.1))
                  : Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(14),
              border: isActive
                  ? Border.all(color: Colors.white, width: 2)
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickStats(AppProvider provider) {
    final stats = provider.getStatistics();
    
    return Row(
      children: [
        Expanded(
          child: SmallStatCard(
            title: 'Strähne',
            value: '${stats['currentStreak']} Tage',
            icon: Icons.local_fire_department,
            color: AppTheme.warningColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SmallStatCard(
            title: 'Punkte',
            value: '${stats['totalPoints']}',
            icon: Icons.star,
            color: AppTheme.primaryColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SmallStatCard(
            title: 'Wochenziele',
            value: '${stats['weeklyGoalDays']}/7',
            icon: Icons.flag,
            color: AppTheme.successColor,
          ),
        ),
      ],
    );
  }

  Widget _buildActivityTracking(AppProvider provider) {
    final todayRecord = provider.todayRecord;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Aktivitäten heute',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildActivityButton(
                'Bewegung',
                Icons.directions_run,
                '${todayRecord.physicalActivityMinutes}min',
                AppTheme.activityColor,
                () => _showActivityDialog(context, provider, 'activity'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActivityButton(
                'Draußen',
                Icons.park,
                '${todayRecord.outdoorMinutes}min',
                AppTheme.outdoorColor,
                () => _showActivityDialog(context, provider, 'outdoor'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildSleepButton(provider),
      ],
    );
  }

  Widget _buildActivityButton(String label, IconData icon, String value, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.add_circle, color: color, size: 28),
          ],
        ),
      ),
    );
  }

  Widget _buildSleepButton(AppProvider provider) {
    final sleepQuality = provider.todayRecord.sleepQuality;
    final hasLogged = sleepQuality != null;
    
    return GestureDetector(
      onTap: () => _showSleepDialog(context, provider),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.sleepColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.sleepColor.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppTheme.sleepColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.bedtime, color: AppTheme.sleepColor, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Schlafqualität',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.sleepColor,
                    ),
                  ),
                  Text(
                    hasLogged ? _getSleepQualityText(sleepQuality) : 'Noch nicht eingetragen',
                    style: TextStyle(
                      fontSize: hasLogged ? 18 : 14,
                      fontWeight: hasLogged ? FontWeight.bold : FontWeight.normal,
                      color: AppTheme.sleepColor,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              hasLogged ? Icons.check_circle : Icons.add_circle,
              color: AppTheme.sleepColor,
              size: 28,
            ),
          ],
        ),
      ),
    );
  }

  String _getSleepQualityText(String quality) {
    switch (quality) {
      case 'great': return 'Super geschlafen!';
      case 'good': return 'Gut geschlafen';
      case 'okay': return 'Okay geschlafen';
      case 'poor': return 'Schlecht geschlafen';
      default: return quality;
    }
  }

  Widget _buildChallengesSection(AppProvider provider, List challenges) {
    if (challenges.isEmpty) return const SizedBox();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Heutige Herausforderungen',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {},
              child: const Text('Alle'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...challenges.map((challenge) => ChallengeCard(
          challenge: challenge,
          onComplete: () {
            provider.completeChallenge(challenge.id);
            _confettiController.play();
          },
        )),
      ],
    );
  }

  void _showAddTimeDialog(BuildContext context, AppProvider provider) {
    int minutes = 15;
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Medienzeit eintragen',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      if (minutes > 5) setState(() => minutes -= 5);
                    },
                    icon: const Icon(Icons.remove_circle, size: 40, color: AppTheme.primaryColor),
                  ),
                  const SizedBox(width: 20),
                  Text(
                    '$minutes min',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 20),
                  IconButton(
                    onPressed: () => setState(() => minutes += 5),
                    icon: const Icon(Icons.add_circle, size: 40, color: AppTheme.primaryColor),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [15, 30, 45, 60].map((m) => ChoiceChip(
                  label: Text('$m min'),
                  selected: minutes == m,
                  onSelected: (_) => setState(() => minutes = m),
                  selectedColor: AppTheme.primaryColor.withValues(alpha: 0.2),
                )).toList(),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    provider.addScreenTime(minutes);
                    Navigator.pop(context);
                  },
                  child: const Text('Hinzufügen'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _showActivityDialog(BuildContext context, AppProvider provider, String type) {
    int minutes = 15;
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                type == 'activity' ? 'Bewegung eintragen' : 'Zeit draußen eintragen',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      if (minutes > 5) setState(() => minutes -= 5);
                    },
                    icon: Icon(
                      Icons.remove_circle,
                      size: 40,
                      color: type == 'activity' ? AppTheme.activityColor : AppTheme.outdoorColor,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Text(
                    '$minutes min',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 20),
                  IconButton(
                    onPressed: () => setState(() => minutes += 5),
                    icon: Icon(
                      Icons.add_circle,
                      size: 40,
                      color: type == 'activity' ? AppTheme.activityColor : AppTheme.outdoorColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [15, 30, 45, 60].map((m) => ChoiceChip(
                  label: Text('$m min'),
                  selected: minutes == m,
                  onSelected: (_) => setState(() => minutes = m),
                  selectedColor: (type == 'activity' ? AppTheme.activityColor : AppTheme.outdoorColor).withValues(alpha: 0.2),
                )).toList(),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: type == 'activity' ? AppTheme.activityColor : AppTheme.outdoorColor,
                  ),
                  onPressed: () {
                    if (type == 'activity') {
                      provider.addPhysicalActivity(minutes);
                    } else {
                      provider.addOutdoorTime(minutes);
                    }
                    Navigator.pop(context);
                  },
                  child: const Text('Hinzufügen'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _showSleepDialog(BuildContext context, AppProvider provider) {
    String? selectedQuality = provider.todayRecord.sleepQuality;
    
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Wie hast du heute Nacht geschlafen?',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildSleepOption('great', 'Super!', '\u{1F60A}', selectedQuality, (q) => setState(() => selectedQuality = q)),
                  _buildSleepOption('good', 'Gut', '\u{1F642}', selectedQuality, (q) => setState(() => selectedQuality = q)),
                  _buildSleepOption('okay', 'Okay', '\u{1F610}', selectedQuality, (q) => setState(() => selectedQuality = q)),
                  _buildSleepOption('poor', 'Schlecht', '\u{1F634}', selectedQuality, (q) => setState(() => selectedQuality = q)),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.sleepColor,
                  ),
                  onPressed: selectedQuality != null ? () {
                    provider.setSleepQuality(selectedQuality!);
                    Navigator.pop(context);
                  } : null,
                  child: const Text('Speichern'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSleepOption(String value, String label, String emoji, String? selected, Function(String) onSelect) {
    final isSelected = selected == value;
    
    return GestureDetector(
      onTap: () => onSelect(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.sleepColor.withValues(alpha: 0.2) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
          border: isSelected ? Border.all(color: AppTheme.sleepColor, width: 2) : null,
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? AppTheme.sleepColor : AppTheme.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
