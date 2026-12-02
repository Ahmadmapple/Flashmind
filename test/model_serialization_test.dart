import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flashmind/models/flashcard.dart';
import 'package:flashmind/models/flashcard_set.dart';
import 'package:flashmind/models/study_session.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Flashcard serialization', () {
    test('toMap dan fromMap mempertahankan seluruh field', () {
      final createdAt = DateTime(2026, 12, 2, 10, 30);
      final card = Flashcard(
        id: 'card-1',
        setId: 'set-1',
        frontText: 'Apa itu Flutter?',
        backText: 'UI toolkit lintas platform dari Google.',
        createdAt: createdAt,
      );

      final map = card.toMap();
      final parsed = Flashcard.fromMap(map, card.id);

      expect(map['createdAt'], isA<Timestamp>());
      expect(parsed.id, 'card-1');
      expect(parsed.setId, 'set-1');
      expect(parsed.frontText, card.frontText);
      expect(parsed.backText, card.backText);
      expect(parsed.createdAt, createdAt);
    });
  });

  group('FlashcardSet serialization', () {
    test('toMap dan fromMap menangani lastStudiedAt null dan terisi', () {
      final createdAt = DateTime(2026, 12, 1, 8, 0);
      final studiedAt = DateTime(2026, 12, 2, 9, 15);
      final card = Flashcard(
        id: 'c-1',
        setId: 's-1',
        frontText: 'Depan',
        backText: 'Belakang',
        createdAt: createdAt,
      );

      final setWithoutStudy = FlashcardSet(
        id: 's-1',
        title: 'Jaringan Komputer',
        description: 'Materi dasar lapisan OSI',
        createdAt: createdAt,
      );
      final parsedEmpty = FlashcardSet.fromMap(
        setWithoutStudy.toMap(),
        setWithoutStudy.id,
      );
      expect(parsedEmpty.lastStudiedAt, isNull);
      expect(parsedEmpty.cardCount, 0);

      final setWithStudy = setWithoutStudy.copyWith(
        lastStudiedAt: studiedAt,
        cards: [card],
      );
      final parsedFull = FlashcardSet.fromMap(
        setWithStudy.toMap(),
        setWithStudy.id,
        cards: [card],
      );
      expect(parsedFull.title, 'Jaringan Komputer');
      expect(parsedFull.description, 'Materi dasar lapisan OSI');
      expect(parsedFull.lastStudiedAt, studiedAt);
      expect(parsedFull.cardCount, 1);
    });
  });

  group('StudySession serialization', () {
    test('toMap dan fromMap mempertahankan hasil kartu dan metrik', () {
      final startedAt = DateTime(2026, 12, 2, 14, 0);
      final revealedAt = DateTime(2026, 12, 2, 14, 0, 5);
      final evaluatedAt = DateTime(2026, 12, 2, 14, 0, 8);
      final finishedAt = DateTime(2026, 12, 2, 14, 1);

      final result = StudyCardResult(
        cardId: 'c-1',
        frontShownAt: startedAt,
        answerRevealedAt: revealedAt,
        evaluatedAt: evaluatedAt,
        isCorrect: true,
        duration: const Duration(seconds: 8),
      );

      final session = StudySession(
        id: 'ses-1',
        setId: 's-1',
        startedAt: startedAt,
        finishedAt: finishedAt,
        status: StudySessionStatus.completed,
        cardOrder: const ['c-1'],
        nextCardIndex: 1,
        cardResults: [result],
        totalDuration: const Duration(seconds: 8),
        correctCount: 1,
        wrongCount: 0,
        accuracy: 100.0,
        averageCardDuration: const Duration(seconds: 8),
        setTitle: 'Jaringan Komputer',
      );

      final parsed = StudySession.fromMap(session.toMap(), session.id);

      expect(parsed.id, 'ses-1');
      expect(parsed.status, StudySessionStatus.completed);
      expect(parsed.finishedAt, finishedAt);
      expect(parsed.cardOrder, ['c-1']);
      expect(parsed.cardResults.length, 1);
      expect(parsed.cardResults.first.isCorrect, isTrue);
      expect(parsed.cardResults.first.duration, const Duration(seconds: 8));
      expect(parsed.accuracy, 100.0);
      expect(parsed.setTitle, 'Jaringan Komputer');
    });
  });
}
