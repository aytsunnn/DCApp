import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthService with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Текущий пользователь (null если не авторизован)
  User? get currentUser => _auth.currentUser;

  // Поток изменений состояния авторизации (используем в StreamBuilder)
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Регистрация по email + пароль
  Future<User?> registerWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      notifyListeners();
      return credential.user;
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case 'weak-password':
          errorMessage = 'Пароль слишком слабый';
          break;
        case 'email-already-in-use':
          errorMessage = 'Этот email уже зарегистрирован';
          break;
        case 'invalid-email':
          errorMessage = 'Некорректный email';
          break;
        default:
          errorMessage = 'Ошибка: ${e.message}';
      }
      throw errorMessage; // или return null + print(e)
    } catch (e) {
      throw 'Неизвестная ошибка регистрации';
    }
  }

  // Вход по email + пароль
  Future<User?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      notifyListeners();
      return credential.user;
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case 'user-not-found':
          errorMessage = 'Пользователь не найден';
          break;
        case 'wrong-password':
          errorMessage = 'Неверный пароль';
          break;
        case 'invalid-email':
          errorMessage = 'Некорректный email';
          break;
        default:
          errorMessage = 'Ошибка: ${e.message}';
      }
      throw errorMessage;
    } catch (e) {
      throw 'Неизвестная ошибка входа';
    }
  }

  // Выход
  Future<void> signOut() async {
    await _auth.signOut();
    notifyListeners();
  }

  // Получить UID текущего пользователя (удобно для Firestore)
  String? get currentUserUid => _auth.currentUser?.uid;
}
