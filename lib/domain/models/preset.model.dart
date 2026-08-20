class Preset {
  final String id;
  final String name;
  final int focusMin;
  final int shortStopMin;
  final int longStopMin;
  final int pomosUntilLongStop;
  final int updatedAt;

  const Preset({
    required this.id,
    required this.name,
    required this.focusMin,
    required this.shortStopMin,
    required this.longStopMin,
    required this.pomosUntilLongStop,
    required this.updatedAt,
  });

  static const Preset classic = Preset(
    id: 'classic',
    name: 'classic',
    focusMin: 25,
    shortStopMin: 5,
    longStopMin: 15,
    pomosUntilLongStop: 4,
    updatedAt: 0,
  );

  factory Preset.fromJson(Map<String, dynamic> json) {
    return Preset(
      id: json['id'],
      name: json['name'],
      focusMin: json['focusMin'],
      shortStopMin: json['shortStopMin'],
      longStopMin: json['longStopMin'],
      pomosUntilLongStop: json['pomosUntilLongStop'],
      updatedAt: json['updatedAt'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'focusMin': focusMin,
    'shortStopMin': shortStopMin,
    'longStopMin': longStopMin,
    'pomosUntilLongStop': pomosUntilLongStop,
    'updatedAt': updatedAt,
  };

  Preset copyWith({
    String? id,
    String? name,
    int? focusMin,
    int? shortStopMin,
    int? longStopMin,
    int? pomosUntilLongStop,
    int? updatedAt,
  }) {
    return Preset(
      id: id ?? this.id,
      name: name ?? this.name,
      focusMin: focusMin ?? this.focusMin,
      shortStopMin: shortStopMin ?? this.shortStopMin,
      longStopMin: longStopMin ?? this.longStopMin,
      pomosUntilLongStop: pomosUntilLongStop ?? this.pomosUntilLongStop,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Preset &&
          other.id == id &&
          other.name == name &&
          other.focusMin == focusMin &&
          other.shortStopMin == shortStopMin &&
          other.longStopMin == longStopMin &&
          other.pomosUntilLongStop == pomosUntilLongStop &&
          other.updatedAt == updatedAt;

  @override
  int get hashCode => Object.hash(
    id,
    name,
    focusMin,
    shortStopMin,
    longStopMin,
    pomosUntilLongStop,
    updatedAt,
  );
}
