class ActorDetails {
  final int id;
  final String name;
  final String biography;
  final String knownForDepartment;
  final String? birthday;
  final String? deathday;
  final String? placeOfBirth;
  final String? profilePath;

  const ActorDetails({
    required this.id,
    required this.name,
    required this.biography,
    required this.knownForDepartment,
    required this.birthday,
    required this.deathday,
    required this.placeOfBirth,
    required this.profilePath,
  });
}
