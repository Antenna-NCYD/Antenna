int _levenshteinDistance(String a, String b) {
  final matrix = List.generate(
    a.length + 1,
        (_) => List<int>.filled(b.length + 1, 0),
  );

  for (int i = 0; i <= a.length; i++) {
    matrix[i][0] = i;
  }

  for (int j = 0; j <= b.length; j++) {
    matrix[0][j] = j;
  }

  for (int i = 1; i <= a.length; i++) {
    for (int j = 1; j <= b.length; j++) {
      final cost = a[i - 1] == b[j - 1] ? 0 : 1;

      matrix[i][j] = [
        matrix[i - 1][j] + 1,
        matrix[i][j - 1] + 1,
        matrix[i - 1][j - 1] + cost,
      ].reduce((a, b) => a < b ? a : b);
    }
  }

  return matrix[a.length][b.length];
}

bool matchesSearch(String name, String query) {
  if (query.isEmpty) return true;

  name = name.toLowerCase();
  query = query.toLowerCase();

  if (name.contains(query)) return true;

  final words = name.split(RegExp(r'\s+'));

  for (final word in words) {
    final distance = _levenshteinDistance(word, query);

    final maxErrors = query.length >= 6 ? 2 : 1;

    if (distance <= maxErrors) {
      return true;
    }
  }

  return false;
}