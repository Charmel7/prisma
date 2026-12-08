/// Progression utilisateur en session (en mémoire, non persistante dans ce prototype).
class UserProgress {
  const UserProgress({
    this.sessionsCompleted = 0,
    this.skillsPracticed = const [],
  });

  final int sessionsCompleted;

  /// Libellés des compétences pratiquées lors de la dernière session.
  final List<String> skillsPracticed;

  UserProgress copyWith({
    int? sessionsCompleted,
    List<String>? skillsPracticed,
  }) {
    return UserProgress(
      sessionsCompleted: sessionsCompleted ?? this.sessionsCompleted,
      skillsPracticed: skillsPracticed ?? this.skillsPracticed,
    );
  }
}
