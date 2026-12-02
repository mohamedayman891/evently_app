class UserDM {
  static late UserDM currentUser;
  static const collectionName = "users";
  late String id;
  late String email;
  late String name;
  late List<String> favorites;

  UserDM({
    required this.id,
    required this.email,
    required this.name,
    List<String> favorites = const [],
  }) : favorites = List<String>.from(favorites);

  UserDM.fromJson(Map json) {
    id = json["id"];
    email = json["email"];
    name = json["name"];
    List<dynamic> favoritesJson = json["favorites"] ?? [];
    favorites = favoritesJson.map((fav) => fav.toString()).toList();
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "email": email,
    "name": name,
    "favorites": favorites,
  };
}
