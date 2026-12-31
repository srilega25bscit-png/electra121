import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/services/auth/auth_service.dart';
import 'package:rainwater_calculator/services/bookmarks/bookmark_service.dart';
import 'package:rainwater_calculator/services/faq/faq_service.dart';
import 'package:rainwater_calculator/services/localization/localization_service.dart';
import 'package:rainwater_calculator/services/quiz/quiz_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('AuthService', () {
    test('registers, logs in, verifies email, and logs out', () async {
      final auth = AuthService();
      final user = await auth.register(
        name: 'Test Voter',
        email: 'voter@example.com',
        password: 'password123',
      );
      expect(user.isVerified, isFalse);

      final verified = await auth.verifyEmail('123456');
      expect(verified.isVerified, isTrue);

      await auth.logout();
      expect(await auth.getCurrentUser(), isNull);

      final loggedIn = await auth.login(
        email: 'voter@example.com',
        password: 'password123',
      );
      expect(loggedIn.email, 'voter@example.com');
    });
  });

  group('FaqService & QuizService', () {
    test('filters FAQs by category and query', () {
      final faq = FaqService();
      final results = faq.search(query: 'VVPAT', category: 'Voting Day');
      expect(results, isNotEmpty);
    });

    test('returns questions by difficulty and records progress', () async {
      final quiz = QuizService();
      expect(quiz.getQuestions(QuizDifficulty.easy), isNotEmpty);
      await quiz.recordResult(2);
      final (best, count) = await quiz.loadProgress();
      expect(best, 2);
      expect(count, 1);
    });
  });

  group('BookmarkService & LocalizationService', () {
    test('adds and removes bookmarks', () async {
      final service = BookmarkService();
      final added = await service.addBookmark(
        const BookmarkItem(id: 'x1', title: 'Test', category: 'Guide', summary: 'Summary'),
      );
      expect(added.any((b) => b.id == 'x1'), isTrue);
      final removed = await service.removeBookmark('x1');
      expect(removed.any((b) => b.id == 'x1'), isFalse);
    });

    test('switches between English and Tamil', () async {
      final loc = LocalizationService();
      await loc.setLanguage(AppLanguage.ta);
      expect(loc.isTamil, isTrue);
      expect(loc.tr('home'), 'முகப்பு');
    });
  });
}
