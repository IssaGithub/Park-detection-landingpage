import 'package:flutter/material.dart';

class IconHelper {
  static IconData getIcon(String iconName) {
    switch (iconName) {
      case 'star':
        return Icons.star;
      case 'local_fire_department':
        return Icons.local_fire_department;
      case 'emoji_events':
        return Icons.emoji_events;
      case 'military_tech':
        return Icons.military_tech;
      case 'directions_run':
        return Icons.directions_run;
      case 'fitness_center':
        return Icons.fitness_center;
      case 'nature_people':
        return Icons.nature_people;
      case 'sports_score':
        return Icons.sports_score;
      case 'bedtime':
        return Icons.bedtime;
      case 'nights_stay':
        return Icons.nights_stay;
      case 'do_not_disturb_on':
        return Icons.do_not_disturb_on;
      case 'whatshot':
        return Icons.whatshot;
      case 'celebration':
        return Icons.celebration;
      case 'workspace_premium':
        return Icons.workspace_premium;
      case 'trending_up':
        return Icons.trending_up;
      case 'psychology':
        return Icons.psychology;
      case 'timer':
        return Icons.timer;
      case 'park':
        return Icons.park;
      case 'wb_sunny':
        return Icons.wb_sunny;
      case 'menu_book':
        return Icons.menu_book;
      case 'palette':
        return Icons.palette;
      case 'family_restroom':
        return Icons.family_restroom;
      case 'flag':
        return Icons.flag;
      case 'nature':
        return Icons.nature;
      case 'visibility_off':
        return Icons.visibility_off;
      case 'weekend':
        return Icons.weekend;
      default:
        return Icons.help_outline;
    }
  }

  static String getAvatarEmoji(String avatarId) {
    switch (avatarId) {
      case 'avatar_1':
        return '\u{1F9D1}';
      case 'avatar_2':
        return '\u{1F9D2}';
      case 'avatar_3':
        return '\u{1F467}';
      case 'avatar_4':
        return '\u{1F466}';
      case 'avatar_5':
        return '\u{1F9B8}';
      case 'avatar_6':
        return '\u{1F9B9}';
      case 'avatar_7':
        return '\u{1F47E}';
      case 'avatar_8':
        return '\u{1F916}';
      case 'avatar_9':
        return '\u{1F431}';
      case 'avatar_10':
        return '\u{1F436}';
      default:
        return '\u{1F9D1}';
    }
  }

  static List<String> get availableAvatars => [
    'avatar_1',
    'avatar_2',
    'avatar_3',
    'avatar_4',
    'avatar_5',
    'avatar_6',
    'avatar_7',
    'avatar_8',
    'avatar_9',
    'avatar_10',
  ];
}
