class WheatherModel {
  List<dynamic> country;

  WheatherModel({required this.country});

  factory WheatherModel.fromjson(Map<String, dynamic> json) {
    return WheatherModel(country: json["country"]);
  }
}
