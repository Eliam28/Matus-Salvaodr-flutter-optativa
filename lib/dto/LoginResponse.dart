class Loginresponse {

  final int id;
  final String username;
  final String email;
  final String firstName;
  final String gender;
  final String image;
  final String lastName;
  final String accessToken;
  final String refreshToken;

  Loginresponse({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.gender,
    required this.image,
    required this.lastName,
    required this.accessToken,
    required this.refreshToken
  });

  factory Loginresponse.fromJson(Map<String,dynamic> json){
    return Loginresponse(
      id: json["id"], 
      username: json["username"], 
      email: json["email"], 
      firstName: json["firstName"], 
      gender: json["gender"],
      image: json["image"],
      lastName: json["lastName"], 
      accessToken: json["accessToken"],
      refreshToken: json["refreshToken"]
    );
  }
}