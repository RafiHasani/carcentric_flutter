class CarBrandModel {
  String? id;
  String? name;
  String? slug;
  String? logoUrl;
  bool? isActive;
  String? createdAt;

  CarBrandModel({
    this.id,
    this.name,
    this.slug,
    this.logoUrl,
    this.isActive,
    this.createdAt,
  });

  CarBrandModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    slug = json['slug'];
    logoUrl = json['logoUrl'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['slug'] = slug;
    data['logoUrl'] = logoUrl;
    data['isActive'] = isActive;
    data['createdAt'] = createdAt;
    return data;
  }
}
