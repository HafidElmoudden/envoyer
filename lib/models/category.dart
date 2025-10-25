class Category {
  Category({this.id, this.name, this.icon});

  int? id;
  String? name;
  String? icon;

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["id"],
        name: json["name"],
        icon: json["icon"],
      );
}

class SubCategory extends Category {
  SubCategory({int? id, String? name, String? icon})
      : super(id: id, name: name, icon: icon);
      
  factory SubCategory.fromJson(Map<String, dynamic> json) => SubCategory(
        id: json["id"],
        name: json["name"],
        icon: json["icon"],
      );
}
