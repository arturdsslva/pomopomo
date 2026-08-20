import 'preset.model.dart';
import 'session.model.dart';

class Backup {
  final int schemaVersion;
  final int createdAt;
  final String appVersion;
  final List<Preset> presets;
  final List<Session> sessions;

  const Backup({
    required this.schemaVersion,
    required this.createdAt,
    required this.appVersion,
    required this.presets,
    required this.sessions,
  });

  factory Backup.fromJson(Map<String, dynamic> json) => Backup(
    schemaVersion: json['schemaVersion'],
    createdAt: json['createdAt'],
    appVersion: json['appVersion'],
    presets: (json['presets'] as List)
        .map((p) => Preset.fromJson(p as Map<String, dynamic>))
        .toList(),
    sessions: (json['sessions'] as List)
        .map((s) => Session.fromJson(s as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'schemaVersion': schemaVersion,
    'createdAt': createdAt,
    'appVersion': appVersion,
    'presets': presets.map((p) => p.toJson()).toList(),
    'sessions': sessions.map((s) => s.toJson()).toList(),
  };
}
