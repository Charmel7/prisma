/// Facette d'analyse représentant un indice observé (Source, Image, Contexte, Observation).
class Facet {
  const Facet({
    required this.icon,
    required this.title,
    required this.description,
  });

  final String icon;
  final String title;
  final String description;

  factory Facet.fromJson(Map<String, dynamic> json) {
    return Facet(
      icon: json['icon'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
    );
  }
}
