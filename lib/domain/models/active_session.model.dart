import 'preset.model.dart';
import 'session.type.dart';

class ActiveSession {
  final SessionType type;
  final int startTime;
  final int endTime;
  final int? pausedTime;
  final int pomosInCycle;
  final Preset preset;

  const ActiveSession({
    required this.type,
    required this.startTime,
    required this.endTime,
    required this.pausedTime,
    required this.pomosInCycle,
    required this.preset,
  });

  bool get isPaused => pausedTime != null;

  Duration remainingTime(DateTime now) {
    final referenceMs = pausedTime ?? now.millisecondsSinceEpoch;
    final ms = endTime - referenceMs;

    return Duration(milliseconds: ms < 0 ? 0 : ms);
  }

  bool finished(DateTime now) {
    if (isPaused) {
      return false;
    }

    return now.millisecondsSinceEpoch >= endTime;
  }

  ActiveSession stoppedNow(DateTime now) =>
      copyWith(pausedTime: now.millisecondsSinceEpoch);

  ActiveSession resumeNow(DateTime now) {
    final pauseMs = now.millisecondsSinceEpoch - pausedTime!;

    return ActiveSession(
      type: type,
      startTime: startTime,
      endTime: endTime + pauseMs,
      pausedTime: null,
      pomosInCycle: pomosInCycle,
      preset: preset,
    );
  }

  ActiveSession copyWith({
    SessionType? type,
    int? startTime,
    int? endTime,
    int? pausedTime,
    int? pomosInCycle,
    Preset? preset,
  }) => ActiveSession(
    type: type ?? this.type,
    startTime: startTime ?? this.startTime,
    endTime: endTime ?? this.endTime,
    pausedTime: pausedTime ?? this.pausedTime,
    pomosInCycle: pomosInCycle ?? this.pomosInCycle,
    preset: preset ?? this.preset,
  );

  factory ActiveSession.fromJson(Map<String, dynamic> json) => ActiveSession(
    type: SessionTypeJson.fromJson(json['type'] as String),
    startTime: json['startTime'],
    endTime: json['endTime'],
    pausedTime: json['pausedTime'],
    pomosInCycle: json['pomosInCycle'],
    preset: Preset.fromJson(json['preset'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'type': type.toJson(),
    'startTime': startTime,
    'endTime': endTime,
    'pausedTime': pausedTime,
    'pomosInCycle': pomosInCycle,
    'preset': preset.toJson(),
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ActiveSession &&
          other.type == type &&
          other.startTime == startTime &&
          other.endTime == endTime &&
          other.pausedTime == pausedTime &&
          other.pomosInCycle == pomosInCycle &&
          other.preset == preset;

  @override
  int get hashCode =>
      Object.hash(type, startTime, endTime, pausedTime, pomosInCycle, preset);
}
