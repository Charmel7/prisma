/// Représente un segment de texte à vocaliser.
///
/// Chaque segment porte un [text] et un [role] (utile pour le debug).
class SpeechSegment {
  final String text;
  final String role;

  const SpeechSegment(this.text, {this.role = 'text'});

  @override
  String toString() => 'SpeechSegment(role: \$role, text: \$text)';
}