import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/providers/quiz_provider.dart';

class QuizProviderScreen extends StatelessWidget {
  const QuizProviderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => QuizProvider(),
      child: Consumer<QuizProvider>(
        builder: (context, quizProvider, _) {
          if (quizProvider.isFinished) {
            return _SummaryPage(quizProvider: quizProvider);
          }
          return _QuizPage(quizProvider: quizProvider);
        },
      ),
    );
  }
}

class _QuizPage extends StatelessWidget {
  final QuizProvider quizProvider;

  const _QuizPage({required this.quizProvider});

  @override
  Widget build(BuildContext context) {
    final question = quizProvider.currentQuestion;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz - Provider'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildProgressIndicator(context),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (question.imagePath.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              question.imagePath,
                              height: 180,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => Container(
                                height: 180,
                                color: Colors.grey[300],
                                child: const Icon(Icons.image, size: 64),
                              ),
                            ),
                          ),
                        ),
                      Text(
                        question.text,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () => quizProvider.answerQuestion(true),
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.green.shade600,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                elevation: 2,
                                shadowColor: Colors.black.withValues(alpha: 0.25),
                              ),
                              icon: const Icon(Icons.check),
                              label: const Text('VRAI'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () => quizProvider.answerQuestion(false),
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.red.shade600,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                                elevation: 2,
                                shadowColor: Colors.black.withValues(alpha: 0.25),
                              ),
                              icon: const Icon(Icons.close),
                              label: const Text('FAUX'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        LinearProgressIndicator(
          value: (quizProvider.currentIndex + 1) / quizProvider.totalQuestions,
          borderRadius: BorderRadius.circular(8),
          minHeight: 8,
        ),
        const SizedBox(height: 8),
        Text(
          "Question ${quizProvider.currentIndex + 1} / ${quizProvider.totalQuestions}",
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.secondary,
          ),
        ),
      ],
    );
  }
}

class _SummaryPage extends StatelessWidget {
  final QuizProvider quizProvider;

  const _SummaryPage({required this.quizProvider});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Récapitulatif - Provider"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
                  child: Column(
                    children: [
                      Text(
                        "Score Final",
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "${quizProvider.score} / ${quizProvider.totalQuestions}",
                        style: theme.textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                "Détail des réponses",
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ...List.generate(quizProvider.questions.length, (i) {
                final isGood = quizProvider.userResults[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isGood ? Colors.green.shade100 : Colors.red.shade100,
                      child: Icon(
                        isGood ? Icons.check : Icons.close,
                        color: isGood ? Colors.green.shade800 : Colors.red.shade800,
                      ),
                    ),
                    title: Text(
                      quizProvider.questions[i].text,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                );
              }),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.home),
                label: const Text("Retour à l'accueil"),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => quizProvider.resetQuiz(),
                icon: const Icon(Icons.refresh),
                label: const Text("Recommencer"),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
