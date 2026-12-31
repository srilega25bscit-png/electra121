import 'package:material_ui/material_ui.dart';

import '../services/quiz/quiz_service.dart';
import '../widgets/app_card.dart';
import '../widgets/primary_button.dart';
import '../widgets/responsive_layout.dart';

/// Interactive multiple-choice voter awareness quiz with difficulty levels,
/// instant explanations, scores, and learning progress.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final _service = QuizService();
  QuizDifficulty _difficulty = QuizDifficulty.easy;
  late List<QuizQuestion> _questions;

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  int _bestScore = 0;
  int _completedCount = 0;

  @override
  void initState() {
    super.initState();
    _questions = _service.getQuestions(_difficulty);
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final (best, completed) = await _service.loadProgress();
    if (!mounted) return;
    setState(() {
      _bestScore = best;
      _completedCount = completed;
    });
  }

  void _changeDifficulty(QuizDifficulty difficulty) {
    setState(() {
      _difficulty = difficulty;
      _questions = _service.getQuestions(difficulty);
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final isCorrect = index == _questions[_currentIndex].correctIndex;
    setState(() {
      _selectedOption = index;
      if (isCorrect) _score++;
    });
  }

  Future<void> _nextQuestion() async {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      await _service.recordResult(_score);
      await _loadProgress();
      if (!mounted) return;
      setState(() => _finished = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final question = _questions[_currentIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Voter Awareness Quiz')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          maxWidth: 680,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Learning Progress Banner
              AppCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Learning Progress', style: theme.textTheme.titleMedium),
                        Text(
                          'Completed: $_completedCount • Best Score: $_bestScore',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    Icon(Icons.emoji_events_rounded, color: primary, size: 30),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Difficulty Selector
              Wrap(
                spacing: 8,
                children: QuizDifficulty.values.map((d) {
                  return ChoiceChip(
                    label: Text(d.name.toUpperCase()),
                    selected: _difficulty == d,
                    onSelected: (_) => _changeDifficulty(d),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              if (_finished)
                AppCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(Icons.celebration_rounded, size: 52, color: primary),
                      const SizedBox(height: 12),
                      Text('Quiz Complete!', style: theme.textTheme.headlineMedium),
                      const SizedBox(height: 6),
                      Text(
                        'You scored $_score out of ${_questions.length}',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 20),
                      PrimaryButton(
                        label: 'Try Again',
                        icon: Icons.refresh_rounded,
                        onPressed: () => _changeDifficulty(_difficulty),
                      ),
                    ],
                  ),
                )
              else
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Question ${_currentIndex + 1} of ${_questions.length}',
                        style: theme.textTheme.bodySmall?.copyWith(color: primary),
                      ),
                      const SizedBox(height: 8),
                      Text(question.question, style: theme.textTheme.titleLarge),
                      const SizedBox(height: 16),
                      ...List.generate(question.options.length, (idx) {
                        final isSelected = _selectedOption == idx;
                        final isCorrect = idx == question.correctIndex;
                        Color? tileColor;
                        if (_selectedOption != null) {
                          if (isCorrect) {
                            tileColor = Colors.green.withValues(alpha: 0.14);
                          } else if (isSelected) {
                            tileColor = Colors.red.withValues(alpha: 0.14);
                          }
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: InkWell(
                            onTap: () => _selectOption(idx),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: tileColor,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected ? primary : const Color(0xFFD6E4FF),
                                ),
                              ),
                              child: Text(question.options[idx], style: theme.textTheme.bodyLarge),
                            ),
                          ),
                        );
                      }),
                      if (_selectedOption != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(question.explanation, style: theme.textTheme.bodyMedium),
                        ),
                        const SizedBox(height: 16),
                        PrimaryButton(
                          label: _currentIndex < _questions.length - 1 ? 'Next Question' : 'Finish Quiz',
                          onPressed: _nextQuestion,
                        ),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
