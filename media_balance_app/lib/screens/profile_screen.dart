import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../themes/app_theme.dart';
import '../utils/icon_helper.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        final profile = provider.profile;

        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildProfileHeader(context, provider, profile),
                    const SizedBox(height: 24),
                    _buildGoalSettings(context, provider, profile),
                    const SizedBox(height: 16),
                    _buildAvatarSelection(context, provider, profile),
                    const SizedBox(height: 16),
                    _buildSettingsSection(context, provider, profile),
                    const SizedBox(height: 16),
                    _buildParentSection(context, provider, profile),
                    const SizedBox(height: 16),
                    _buildAboutSection(),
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

  Widget _buildProfileHeader(BuildContext context, AppProvider provider, profile) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => _showNameEditDialog(context, provider, profile),
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  IconHelper.getAvatarEmoji(profile.avatarId),
                  style: const TextStyle(fontSize: 52),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => _showNameEditDialog(context, provider, profile),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  profile.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.edit, color: Colors.white70, size: 18),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Level ${profile.level} - ${profile.levelTitle}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem('${profile.totalPoints}', 'Punkte'),
              _buildStatDivider(),
              _buildStatItem('${profile.currentStreak}', 'Strähne'),
              _buildStatDivider(),
              _buildStatItem('${profile.longestStreak}', 'Rekord'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(
      height: 40,
      width: 1,
      color: Colors.white.withValues(alpha: 0.3),
    );
  }

  Widget _buildGoalSettings(BuildContext context, AppProvider provider, profile) {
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
          const Row(
            children: [
              Icon(Icons.flag, color: AppTheme.primaryColor),
              SizedBox(width: 12),
              Text(
                'Tagesziel',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${profile.dailyGoalMinutes} Minuten',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Empfohlen für ${profile.age} Jahre: ${profile.recommendedDailyMinutes} min',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textLight,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _showGoalEditDialog(context, provider, profile),
                icon: const Icon(Icons.edit, size: 18),
                label: const Text('Ändern'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.1),
                  foregroundColor: AppTheme.primaryColor,
                  elevation: 0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarSelection(BuildContext context, AppProvider provider, profile) {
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
          const Row(
            children: [
              Icon(Icons.face, color: AppTheme.primaryColor),
              SizedBox(width: 12),
              Text(
                'Avatar wählen',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: IconHelper.availableAvatars.map((avatarId) {
              final isSelected = profile.avatarId == avatarId;
              return GestureDetector(
                onTap: () => provider.updateProfile(avatarId: avatarId),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: isSelected 
                        ? AppTheme.primaryColor.withValues(alpha: 0.1)
                        : Colors.grey.shade100,
                    shape: BoxShape.circle,
                    border: isSelected 
                        ? Border.all(color: AppTheme.primaryColor, width: 3)
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      IconHelper.getAvatarEmoji(avatarId),
                      style: const TextStyle(fontSize: 28),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, AppProvider provider, profile) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          _buildSettingsTile(
            'Alter',
            '${profile.age} Jahre',
            Icons.cake,
            () => _showAgeEditDialog(context, provider, profile),
          ),
          const Divider(height: 1),
          _buildSettingsTile(
            'Benachrichtigungen',
            profile.notificationsEnabled ? 'An' : 'Aus',
            Icons.notifications,
            () => provider.updateProfile(
              notificationsEnabled: !profile.notificationsEnabled,
            ),
            trailing: Switch(
              value: profile.notificationsEnabled,
              onChanged: (value) => provider.updateProfile(
                notificationsEnabled: value,
              ),
              activeThumbColor: AppTheme.primaryColor,
            ),
          ),
          const Divider(height: 1),
          _buildSettingsTile(
            'Ton',
            profile.soundEnabled ? 'An' : 'Aus',
            Icons.volume_up,
            () => provider.updateProfile(
              soundEnabled: !profile.soundEnabled,
            ),
            trailing: Switch(
              value: profile.soundEnabled,
              onChanged: (value) => provider.updateProfile(
                soundEnabled: value,
              ),
              activeThumbColor: AppTheme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(String title, String subtitle, IconData icon, VoidCallback onTap, {Widget? trailing}) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppTheme.primaryColor),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: trailing == null ? Text(subtitle) : null,
      trailing: trailing ?? const Icon(Icons.chevron_right, color: AppTheme.textLight),
    );
  }

  Widget _buildParentSection(BuildContext context, AppProvider provider, profile) {
    final hasPin = profile.parentPin != null && profile.parentPin!.isNotEmpty;
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.warningColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.lock, color: AppTheme.warningColor),
            ),
            title: const Text(
              'Eltern-Bereich',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            subtitle: Text(hasPin ? 'PIN geschützt' : 'Kein PIN gesetzt'),
            trailing: const Icon(Icons.chevron_right, color: AppTheme.textLight),
            onTap: () => _showParentPinDialog(context, provider, profile),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.favorite,
            color: AppTheme.accentColor,
            size: 32,
          ),
          const SizedBox(height: 12),
          const Text(
            'MedienBalance',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Version 1.0.0',
            style: TextStyle(
              fontSize: 12,
              color: AppTheme.textLight,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Entwickelt mit Liebe, um Kindern einen\ngesunden Umgang mit Medien zu ermöglichen.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: AppTheme.textLight.withValues(alpha: 0.8),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  void _showNameEditDialog(BuildContext context, AppProvider provider, profile) {
    final controller = TextEditingController(text: profile.name);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Name ändern'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: 'Dein Name',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Abbrechen'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                provider.updateProfile(name: controller.text);
                Navigator.pop(context);
              }
            },
            child: const Text('Speichern'),
          ),
        ],
      ),
    );
  }

  void _showGoalEditDialog(BuildContext context, AppProvider provider, profile) {
    int goalMinutes = profile.dailyGoalMinutes;
    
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
                'Tagesziel festlegen',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Empfohlen für ${profile.age} Jahre: ${profile.recommendedDailyMinutes} Minuten',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.textLight,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                '${goalMinutes ~/ 60}h ${goalMinutes % 60}min',
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(height: 16),
              Slider(
                value: goalMinutes.toDouble(),
                min: 30,
                max: 240,
                divisions: 14,
                label: '${goalMinutes ~/ 60}h ${goalMinutes % 60}min',
                onChanged: (value) => setState(() => goalMinutes = value.toInt()),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('30 min', style: TextStyle(color: AppTheme.textLight)),
                  Text('4 h', style: TextStyle(color: AppTheme.textLight)),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    provider.updateProfile(dailyGoalMinutes: goalMinutes);
                    Navigator.pop(context);
                  },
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

  void _showAgeEditDialog(BuildContext context, AppProvider provider, profile) {
    int age = profile.age;
    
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
                'Alter eingeben',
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
                      if (age > 3) setState(() => age--);
                    },
                    icon: const Icon(Icons.remove_circle, size: 40, color: AppTheme.primaryColor),
                  ),
                  const SizedBox(width: 20),
                  Text(
                    '$age Jahre',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 20),
                  IconButton(
                    onPressed: () {
                      if (age < 18) setState(() => age++);
                    },
                    icon: const Icon(Icons.add_circle, size: 40, color: AppTheme.primaryColor),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    provider.updateProfile(age: age);
                    Navigator.pop(context);
                  },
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

  void _showParentPinDialog(BuildContext context, AppProvider provider, profile) {
    final hasPin = profile.parentPin != null && profile.parentPin!.isNotEmpty;
    final pinController = TextEditingController();
    final newPinController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(hasPin ? 'PIN eingeben' : 'PIN erstellen'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasPin)
              TextField(
                controller: pinController,
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 4,
                decoration: InputDecoration(
                  hintText: 'Aktueller PIN',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            if (!hasPin || pinController.text == profile.parentPin) ...[
              const SizedBox(height: 12),
              TextField(
                controller: newPinController,
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 4,
                decoration: InputDecoration(
                  hintText: hasPin ? 'Neuer PIN' : '4-stelliger PIN',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Abbrechen'),
          ),
          if (hasPin)
            TextButton(
              onPressed: () {
                if (pinController.text == profile.parentPin) {
                  provider.updateProfile(parentPin: '');
                  Navigator.pop(context);
                }
              },
              child: const Text('PIN entfernen'),
            ),
          ElevatedButton(
            onPressed: () {
              if (!hasPin && newPinController.text.length == 4) {
                provider.updateProfile(parentPin: newPinController.text);
                Navigator.pop(context);
              } else if (hasPin && pinController.text == profile.parentPin && newPinController.text.length == 4) {
                provider.updateProfile(parentPin: newPinController.text);
                Navigator.pop(context);
              }
            },
            child: const Text('Speichern'),
          ),
        ],
      ),
    );
  }
}
