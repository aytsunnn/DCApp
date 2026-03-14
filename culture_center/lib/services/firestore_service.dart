import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/event.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Получить ссылку на коллекцию пользователей
  CollectionReference<Map<String, dynamic>> get usersCollection =>
      _db.collection('users');

  // Сохранить/обновить профиль пользователя после регистрации
  Future<void> createOrUpdateUserProfile({
    required String uid,
    required String email,
    String? name,
  }) async {
    await usersCollection.doc(uid).set({
      'email': email,
      'name': name ?? 'Пользователь',
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // Пример: коллекция событий центра культуры
  CollectionReference<Map<String, dynamic>> get eventsCollection =>
      _db.collection('events');

  // Добавить новое событие (только авторизованный пользователь)
  Future<void> addEvent({
    required String title,
    required String description,
    required DateTime date,
    String? imageUrl,
    required String type, // ← новое
    required String branch, // ← новое
    int maxParticipants = 50,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw 'Требуется авторизация';

    await eventsCollection.add({
      'title': title,
      'description': description,
      'date': Timestamp.fromDate(date),
      'imageUrl': imageUrl,
      'type': type,
      'branch': branch,
      'maxParticipants': maxParticipants,
      'currentParticipants': 0,
      'creatorUid': user.uid,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Получить поток всех событий (для ListView в реальном времени)
  Stream<List<Event>> getEventsStream() {
  print('Запрашиваем события из коллекции events...');
  return eventsCollection
      .orderBy('event_date', descending: false)
      .snapshots()
      .map((snapshot) {
        print('Получено документов: ${snapshot.docs.length}');
        for (var doc in snapshot.docs) {
          print('Документ ID: ${doc.id}');
          print('Данные: ${doc.data()}');
        }
        return snapshot.docs.map((doc) {
          try {
            return Event.fromFirestore(doc.data(), doc.id);
          } catch (e) {
            print('Ошибка парсинга документа ${doc.id}: $e');
            return null;
          }
        }).whereType<Event>().toList();
      });
}

  // Пример: регистрация пользователя на событие
  Future<void> registerToEvent(String eventId) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw 'Требуется авторизация';

    await eventsCollection.doc(eventId).update({
      'participants': FieldValue.arrayUnion([user.uid]),
      'currentParticipants': FieldValue.increment(1),
    });
  }
}
