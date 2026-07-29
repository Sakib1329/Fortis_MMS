/// App version row from spLogin CheckLogin section.
class AppVersionModel {
  const AppVersionModel({required this.version});

  final String version;

  factory AppVersionModel.fromResponse(List<Object?> rows) {
    if (rows.isEmpty) return const AppVersionModel(version: '1.0.0');
    final first = rows.first;
    if (first is Map) {
      final map = Map<String, Object?>.from(first);
      final v = map['Version'] ?? map['version'] ?? map['AppVersion'];
      if (v != null) return AppVersionModel(version: v.toString());
    }
    return AppVersionModel(version: first.toString());
  }
}
