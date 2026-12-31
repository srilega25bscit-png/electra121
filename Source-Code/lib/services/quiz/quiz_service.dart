import 'package:shared_preferences/shared_preferences.dart';

enum QuizDifficulty { easy, medium, hard }

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final QuizDifficulty difficulty;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.difficulty,
  });
}

/// Provides voter awareness quiz questions by difficulty and persists
/// the user's best score and completed quizzes count.
class QuizService {
  static const String _bestScoreKey = 'electra_quiz_best_score';
  static const String _completedCountKey = 'electra_quiz_completed_count';

  static const List<QuizQuestion> _questions = [
    QuizQuestion(
      difficulty: QuizDifficulty.easy,
      question: 'What is the minimum age required to register as a voter?',
      options: ['16 years', '18 years', '21 years', '25 years'],
      correctIndex: 1,
      explanation: 'Citizens aged 18 years or older on the qualifying date are eligible to register.',
    ),
    QuizQuestion(
      difficulty: QuizDifficulty.easy,
      question: 'Which form is used for new voter registration?',
      options: ['Form 6', 'Form 8', 'Form 10', 'Form 12'],
      correctIndex: 0,
      explanation: 'Form 6 is used to apply for inclusion of a name in the electoral roll.',
    ),
    QuizQuestion(
      difficulty: QuizDifficulty.medium,
      question: 'Which form is used to correct details or transfer your constituency?',
      options: ['Form 4', 'Form 6A', 'Form 8', 'Form 14'],
      correctIndex: 2,
      explanation: 'Form 8 handles corrections, constituency shifts, and replacement EPIC requests.',
    ),
    QuizQuestion(
      difficulty: QuizDifficulty.medium,
      question: 'How long is the VVPAT paper slip visible to the voter?',
      options: ['3 seconds', '7 seconds', '15 seconds', '30 seconds'],
      correctIndex: 1,
      explanation: 'The VVPAT slip remains visible through the glass window for 7 seconds.',
    ),
    QuizQuestion(
      difficulty: QuizDifficulty.hard,
      question: 'What does EPIC stand for in voter registration?',
      options: [
        'Electoral Public Identity Card',
        'Electors Photo Identity Card',
        'Election Polling ID Code',
        'Electronic Public ID Card',
      ],
      correctIndex: 1,
      explanation: 'EPIC stands for Electors Photo Identity Card, issued by the Election Commission.',
    ),
    QuizQuestion(
      difficulty: QuizDifficulty.hard,
      question: 'Which form is used by overseas (NRI) citizens to register as voters?',
      options: ['Form 6', 'Form 6A', 'Form 7', 'Form 8A'],
      correctIndex: 1,
      explanation: 'Form 6A is specifically designated for overseas electors.',
    ),
  ];

  List<QuizQuestion> getQuestions(QuizDifficulty difficulty) {
    return _questions.where((q) => q.difficulty == difficulty).toList();
  }

  Future<(int bestScore, int completedCount)> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      prefs.getInt(_bestScoreKey) ?? 0,
      prefs.getInt(_completedCountKey) ?? 0,
    );
  }

  Future<void> recordResult(int score) async {
    final prefs = await SharedPreferences.getInstance();
    final currentBest = prefs.getInt(_bestScoreKey) ?? 0;
    final completed = prefs.getInt(_completedCountKey) ?? 0;
    if (score > currentBest) {
      await prefs.setInt(_bestScoreKey, score);
    }
    await prefs.setInt(_completedCountKey, completed + 1);
  }
}
