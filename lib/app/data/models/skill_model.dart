class SkillsResponseModelList {
  List<SkillModel>? data;
  SkillsResponseModelList({this.data});

  SkillsResponseModelList.fromJson(List<dynamic>? json) {
    if (json != null) {
      data = <SkillModel>[];
      json.forEach((v) {
        data!.add(SkillModel.fromJson(v));
      });
    }
  }
}

class SkillModel {
  String? id;
  String? keyword;

  SkillModel({this.id, this.keyword});

  SkillModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    keyword = json['keyword'];
  }
  Map<String, dynamic> toJson() {
    return {"id": id, "keyword": keyword};
  }

  static List<Map<String, dynamic>> skillsListToJson(List<SkillModel> list) {
    return list.map((e) => e.toJson()).toList();
  }
}
