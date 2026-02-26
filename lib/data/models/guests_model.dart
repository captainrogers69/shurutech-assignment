class GetGuestsModelList {
  final List<GuestsModel>? list;
  final String? message;
  final bool? success;

  GetGuestsModelList({
    this.list,
    this.message,
    this.success,
  });

  factory GetGuestsModelList.fromJson(Map<String, dynamic> json) =>
      GetGuestsModelList(
        list: json["list"] == null
            ? []
            : List<GuestsModel>.from(
                json["list"]?.map((x) => GuestsModel.fromJson(x ?? {}))),
        message: json["message"],
        success: json["success"],
      );

  Map<String, dynamic> toJson() => {
        "list": list?.map((x) => x.toJson()),
        "message": message,
        "success": success,
      };
}

class GuestsModel {
  final String? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? avatarUrl;
  final String? initials;

  const GuestsModel({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.avatarUrl,
    this.initials,
  });

  factory GuestsModel.fromJson(Map<String, dynamic> json) {
    return GuestsModel(
      avatarUrl: json['avatarUrl'],
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      initials: json['initials'],
    );
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}
