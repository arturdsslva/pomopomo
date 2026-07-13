class Session {
  final String id;
  final String presetId;
  final int startTime;
  final int endTime;
  final int plannedDuration;
  final int realizedDuration;

  const Session({
    required this.id,
    required this.presetId,
    required this.startTime,
    required this.endTime,
    required this.plannedDuration,
    required this.realizedDuration,
  });

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      id: json['id'],
      presetId: json['presetId'],
      startTime: json['startTime'],
      endTime: json['endTime'],
      plannedDuration: json['plannedDuration'],
      realizedDuration: json['realizedDuration'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'presetId': presetId,
    'startTime': startTime,
    'endTime': endTime,
    'plannedDuration': plannedDuration,
    'realizedDuration': realizedDuration,
  };
}
