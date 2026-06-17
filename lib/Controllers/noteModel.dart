class NoteModel {
  String? id;
  String? title;
  String? content;
  String? createdAt;

  NoteModel({this.id, this.title, this.content, this.createdAt});

  NoteModel.fromJson(Map<String, dynamic> json) {
    if(json["id"] is String) {
      id = json["id"];
    }
    if(json["title"] is String) {
      title = json["title"];
    }
    if(json["content"] is String) {
      content = json["content"];
    }
    if(json["createdAt"] is String) {
      createdAt = json["createdAt"];
    }
  }

  static List<NoteModel> fromList(List<Map<String, dynamic>> list) {
    return list.map(NoteModel.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["title"] = title;
    data["content"] = content;
    data["createdAt"] = createdAt;
    return data;
  }
}
