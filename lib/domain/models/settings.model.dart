class Settings {
  final String? activePresetId;
  final bool autoStart;
  final int updatedAt;

  const Settings({
    required this.activePresetId,
    required this.autoStart,
    required this.updatedAt,
  });

  factory Settings.fromJson(Map<String, dynamic> json) => Settings(
    activePresetId: json['activePresetId'],
    autoStart: json['autoStart'],
    updatedAt: json['updatedAt'],
  );

  Map<String, dynamic> toJson() => {
    'activePresetId': activePresetId,
    'autoStart': autoStart,
    'updatedAt': updatedAt,
  };
}
