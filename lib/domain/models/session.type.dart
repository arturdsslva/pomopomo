enum SessionType { focus, shortStop, longStop }

extension SessionTypeJson on SessionType {
  String toJson() => name;
  static SessionType fromJson(String json) => SessionType.values.byName(json);
}
