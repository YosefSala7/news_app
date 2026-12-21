class SourceModel {
  String id;
  String name;
  String language;
  SourceModel({required this.id, required this.name, required this.language});
  factory SourceModel.fromJson(dynamic json) {
    return SourceModel(
      id: json["id"],
      name: json["name"],
      language: json["language"],
    );
  }
}
