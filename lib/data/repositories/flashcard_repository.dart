import 'package:cloud_firestore/cloud_firestore.dart';

import '../data_sources/predefined_flashcards_data.dart';
import '../providers/firestore_provider.dart';
import '../models/flashcard_model.dart';

class FlashcardRepository {
  final FirestoreProvider _provider;

  FlashcardRepository(this._provider);

  // ignore: unused_element
  CollectionReference<Map<String, dynamic>> _userFlashcards(String userId) {
    // helper kept for future use
    return _provider
        .collection('users/$userId/flashcards')
        .withConverter<Map<String, dynamic>>(
          fromFirestore: (snap, _) => snap.data()!,
          toFirestore: (map, _) => map,
        );
  }

  Stream<List<FlashcardModel>> streamUserFlashcards(String userId) {
    final col = _provider.collection('users/$userId/flashcards');
    return col.snapshots().map(
      (snap) => snap.docs.map((d) => FlashcardModel.fromDoc(d)).toList(),
    );
  }

  Future<void> createFlashcard(String userId, FlashcardModel card) async {
    final doc = _provider.collection('users/$userId/flashcards').doc(card.id);
    await doc.set(card.toMap(), SetOptions(merge: true));
    await updateUserAggregateStats(userId, action: 'created', cardId: card.id);
  }

  Future<void> updateFlashcard(String userId, FlashcardModel card) async {
    final doc = _provider.collection('users/$userId/flashcards').doc(card.id);
    await doc.set(card.toMap(), SetOptions(merge: true));
    await updateUserAggregateStats(userId, action: 'updated', cardId: card.id);
  }

  Future<void> deleteFlashcard(String userId, String id) async {
    final doc = _provider.collection('users/$userId/flashcards').doc(id);
    await doc.delete();
    await updateUserAggregateStats(userId, action: 'deleted', cardId: id);
  }

  Future<void> seedPredefinedCardsIfEmpty(String userId) async {
    try {
      final userDocRef = _provider.collection('users').doc(userId);
      final userDocSnap = await userDocRef.get();
      final userData = userDocSnap.data() as Map<String, dynamic>?;
      final bool alreadySeeded = userData?['hasSeededPredefinedCards'] == true;

      // If user has already been seeded once, NEVER re-insert deleted cards!
      if (alreadySeeded) {
        return;
      }

      final cardsCol = _provider.collection('users/$userId/flashcards');
      final currentCardsSnap = await cardsCol.get();

      if (currentCardsSnap.docs.isEmpty) {
        final batch = FirebaseFirestore.instance.batch();
        for (final card in PredefinedFlashcardsData.allPredefinedCards) {
          final docRef = cardsCol.doc(card.id);
          batch.set(docRef, card.toMap(), SetOptions(merge: true));
        }
        await batch.commit();
      }

      await userDocRef.set({
        'hasSeededPredefinedCards': true,
        'hasSeededPredefinedCardsToday': true,
      }, SetOptions(merge: true));

      await updateUserAggregateStats(userId, action: 'seeded');
    } catch (e) {
      // ignore
    }
  }

  Future<void> updateAllCardsTimestampsToToday(String userId) async {
    try {
      final cardsCol = _provider.collection('users/$userId/flashcards');
      final snap = await cardsCol.get();
      for (final doc in snap.docs) {
        final data = doc.data() as Map<String, dynamic>?;
        final createdVal = data?['createdAt'];
        bool needsUpdate = false;
        if (createdVal == null) {
          needsUpdate = true;
        } else if (createdVal is Timestamp) {
          if (createdVal.toDate().year <= 2025) {
            needsUpdate = true;
          }
        } else if (createdVal is String && createdVal.contains('2025')) {
          needsUpdate = true;
        }

        if (needsUpdate) {
          await doc.reference.update({
            'createdAt': FieldValue.serverTimestamp(),
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }
      }
    } catch (_) {}
  }

  Future<void> markCardAsRead(
    String userId,
    String cardId, {
    String? difficulty,
  }) async {
    try {
      final doc = _provider.collection('users/$userId/flashcards').doc(cardId);
      final updateData = <String, dynamic>{
        'isRead': true,
        'updatedAt': FieldValue.serverTimestamp(),
        'reviewCount': FieldValue.increment(1),
      };
      if (difficulty != null) {
        updateData['difficulty'] = difficulty;
      }
      await doc.set(updateData, SetOptions(merge: true));
      await updateUserAggregateStats(userId, action: 'read', cardId: cardId);
    } catch (_) {}
  }

  Future<void> updateUserAggregateStats(
    String userId, {
    String action = 'updated',
    String? cardId,
  }) async {
    try {
      final snap = await _provider.collection('users/$userId/flashcards').get();
      final docs = snap.docs;
      int mastered = 0;
      int learning = 0;
      int hard = 0;
      int favorites = 0;
      int studiedCount = 0;

      for (final d in docs) {
        final data = d.data() as Map<String, dynamic>?;
        final bool isRead = data?['isRead'] == true ||
            (data?['reviewCount'] != null && (data!['reviewCount'] as num) > 0);
        final diff = (data?['difficulty'] as String?)?.toLowerCase() ?? 'medium';

        if (isRead) {
          studiedCount++;
          if (diff == 'easy') {
            mastered++;
          } else if (diff == 'hard') {
            hard++;
          } else {
            learning++;
          }
        }

        if (data?['isFavorite'] == true) {
          favorites++;
        }
      }

      await _provider.collection('users').doc(userId).set({
        'totalCards': docs.length,
        'masteredCount': mastered,
        'learningCount': learning,
        'hardCount': hard,
        'studiedCount': studiedCount,
        'favoriteCount': favorites,
        'lastAction': action,
        'lastActionCardId': cardId ?? '',
        'lastUpdated': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (_) {}
  }

  Stream<Map<String, dynamic>?> streamUserProfile(String userId) {
    final doc = _provider.collection('users').doc(userId);
    return doc.snapshots().map((snap) => snap.data() as Map<String, dynamic>?);
  }

  Future<void> updateUserStats(String userId, Map<String, dynamic> data) async {
    final doc = _provider.collection('users').doc(userId);
    await doc.set(data, SetOptions(merge: true));
  }

  Future<void> recordActiveSession(String userId) async {
    try {
      final doc = _provider.collection('users').doc(userId);
      final snap = await doc.get();
      final data = snap.data() as Map<String, dynamic>? ?? {};
      final now = DateTime.now();
      final lastActiveTs = data['lastActiveDate'] as Timestamp?;
      int currentStreak = data['streakDays'] is int ? data['streakDays'] as int : 1;

      if (lastActiveTs != null) {
        final lastActive = lastActiveTs.toDate();
        final diffDays = DateTime(now.year, now.month, now.day)
            .difference(DateTime(lastActive.year, lastActive.month, lastActive.day))
            .inDays;
        if (diffDays == 1) {
          currentStreak += 1;
        } else if (diffDays > 1) {
          currentStreak = 1;
        }
      }

      await doc.set({
        'lastActiveDate': FieldValue.serverTimestamp(),
        'streakDays': currentStreak,
      }, SetOptions(merge: true));
    } catch (_) {}
  }
}
