class LookupResponseModelList {
  List<LookupResponseModel>? data;
  LookupResponseModelList({this.data});

  LookupResponseModelList.fromJson(List<dynamic>? json) {
    if (json != null) {
      data = <LookupResponseModel>[];
      json.forEach((v) {
        data!.add(LookupResponseModel.fromJson(v));
      });
    }
  }
}

class LookupResponseModel {
  int? id;
  String? name;

  LookupResponseModel({this.id, this.name});

  LookupResponseModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }
}
