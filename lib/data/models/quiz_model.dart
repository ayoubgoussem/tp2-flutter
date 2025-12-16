class Question {
  final String text;
  final bool isCorrect;
  final String imagePath;

  Question({
    required this.text,
    required this.isCorrect,
    required this.imagePath,
  });

  static List<Question> getQuestions() {
    return [
      Question(
        text: "L'avocat est classé botaniquement comme un fruit.",
        isCorrect: true,
        imagePath: 'assets/avocat.png',
      ),
      Question(
        text: "La rhubarbe est un fruit car on aménage les tiges sucrées.",
        isCorrect: false,
        imagePath: 'assets/rhubarbe.png',
      ),
      Question(
        text: "La banane est une baie au sens botanique",
        isCorrect: true,
        imagePath: 'assets/banane.png',
      ),
      Question(
        text: "Le poivron rouge contient en moyenne plus de vitamine C qu'une orange.",
        isCorrect: true,
        imagePath: 'assets/poivron.png',
      ),
      Question(
        text: "L'aubergine appartient à la même famille botanique que la tomate.",
        isCorrect: true,
        imagePath: 'assets/aubergine.png',
      ),
    ];
  }
}
