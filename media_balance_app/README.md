# MedienBalance

Eine Flutter-App, die Kindern hilft, einen gesunden Umgang mit digitalen Medien zu entwickeln.

## Wissenschaftliche Grundlagen

Diese App basiert auf den neuesten wissenschaftlichen Erkenntnissen zur Mediennutzung bei Kindern:

### Forschungsbasierte Funktionen

1. **Balance statt reiner Restriktion**: Aktuelle Studien (2026) zeigen, dass die negativen Auswirkungen von Bildschirmzeit hauptsächlich durch die Verdrängung gesunder Aktivitäten entstehen. Die App fördert daher aktiv:
   - Körperliche Aktivität (stärkster Mediator, 30-39% der negativen Effekte)
   - Regelmäßige Schlafenszeiten (18-24% der Effekte)
   - Zeit im Freien

2. **Altersgerechte Empfehlungen** (basierend auf AAP-Richtlinien):
   - Unter 5 Jahren: max. 60 Minuten/Tag
   - 5-8 Jahre: max. 90 Minuten/Tag
   - 9-12 Jahre: max. 120 Minuten/Tag
   - Über 12 Jahre: max. 150 Minuten/Tag

3. **Gamification mit Maß**: Im Gegensatz zu vielen Apps, die durch übermäßige Gamification die Bildschirmzeit verlängern, nutzt diese App:
   - Moderate Belohnungssysteme
   - Fokus auf Offline-Aktivitäten
   - Selbstregulation statt Kontrolle

## Features

### Für Kinder
- **Dashboard**: Visuelle Darstellung der täglichen Medienzeit
- **Timer**: Einfaches Tracking der Bildschirmzeit
- **Herausforderungen**: Tägliche und wöchentliche Challenges für gesunde Gewohnheiten
- **Erfolge**: Sammle Auszeichnungen für positives Verhalten
- **Aktivitäts-Tracking**: Dokumentiere Bewegung, Outdoor-Zeit und Schlaf
- **Punkte & Level**: Motivierendes Fortschrittssystem

### Für Eltern
- **PIN-geschützter Bereich**: Einstellungen vor Änderungen schützen
- **Statistiken**: Wöchentliche und monatliche Übersichten
- **Anpassbare Ziele**: Individuelle Tagesziele festlegen
- **Wissenschaftliche Tipps**: Personalisierte Empfehlungen

## Herausforderungen & Belohnungen

### Tägliche Herausforderungen
- Medienzeit-Ziel einhalten
- 30 Minuten draußen verbringen
- 20 Minuten Bewegung
- Bildschirmfreier Morgen
- Früh ins Bett gehen
- Lesezeit
- Kreative Aktivitäten
- Familienzeit

### Wöchentliche Herausforderungen
- 5 von 7 Tagen Ziel erreichen
- 5 aktive Tage
- 5 Stunden draußen insgesamt
- Schlaf-Routine etablieren

### Erfolge
- **Balance**: Für konsequentes Einhalten der Medienzeit
- **Aktivität**: Für körperliche Bewegung
- **Schlaf**: Für gute Schlafgewohnheiten
- **Strähnen**: Für regelmäßige App-Nutzung
- **Spezial**: Für besondere Leistungen

## Installation

### Voraussetzungen
- Flutter SDK (>= 3.13.0)
- Dart SDK (>= 3.13.0)

### Schritte

```bash
# Repository klonen
cd media_balance_app

# Dependencies installieren
flutter pub get

# App starten (Debug-Modus)
flutter run

# Web-Version bauen
flutter build web

# Android-APK bauen
flutter build apk

# iOS-App bauen (nur auf macOS)
flutter build ios
```

## Projektstruktur

```
lib/
├── main.dart                 # App-Einstiegspunkt
├── models/                   # Datenmodelle
│   ├── usage_record.dart     # Nutzungsdaten
│   ├── achievement.dart      # Erfolge
│   ├── challenge.dart        # Herausforderungen
│   └── user_profile.dart     # Benutzerprofil
├── providers/
│   └── app_provider.dart     # State Management
├── screens/
│   ├── home_screen.dart      # Hauptbildschirm
│   ├── achievements_screen.dart
│   ├── stats_screen.dart
│   ├── profile_screen.dart
│   ├── main_screen.dart
│   └── onboarding_screen.dart
├── services/
│   └── storage_service.dart  # Lokale Datenspeicherung
├── themes/
│   └── app_theme.dart        # Design-System
├── utils/
│   └── icon_helper.dart      # Icon-Utilities
└── widgets/                  # Wiederverwendbare UI-Komponenten
    ├── usage_ring.dart
    ├── challenge_card.dart
    ├── achievement_badge.dart
    ├── stat_card.dart
    └── weekly_chart.dart
```

## Technologien

- **Flutter** - Cross-Platform Framework
- **Provider** - State Management
- **Hive** - Lokale Datenbank
- **fl_chart** - Diagramme
- **confetti** - Animations-Effekte

## Wissenschaftliche Referenzen

1. Nature (2026): "Excessive screen time is associated with mental health problems in US children and adolescents"
2. American Academy of Pediatrics (2025): "Digital Ecosystems, Children, and Adolescents: Policy Statement"
3. JMIR Serious Games (2025): "Effectiveness of Gamification Interventions"

## Lizenz

MIT License

---

Entwickelt mit ❤️ für eine gesunde digitale Balance
