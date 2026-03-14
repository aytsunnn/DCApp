import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/event.dart';
import '../core/app_colors.dart';
import '../screens/event_detail_screen.dart';

class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd.MM.yyyy');
    final shortDesc = event.description.length > 90
        ? '${event.description.substring(0, 90)}...'
        : event.description;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => EventDetailScreen(event: event)),
        );
      },
      child: Container(
        width: 320,
        height: 280, // Увеличил высоту
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Фото + дата + тип
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Container(
                    height: 160,
                    width: double.infinity,
                    color: AppColors.primary.withOpacity(0.15),
                    child: event.photoUrl.isNotEmpty
                        ? Image.network(
                            event.photoUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                _placeholderImage(),
                          )
                        : _placeholderImage(),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      dateFormat.format(event.eventDate),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: FutureBuilder<String>(
                    future: _getTypeName(event.typeId),
                    builder: (context, snapshot) {
                      String typeName = 'Мероприятие';

                      if (snapshot.connectionState == ConnectionState.waiting) {
                        typeName = 'Загрузка...';
                      } else if (snapshot.hasData) {
                        typeName = snapshot.data!;
                      }

                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          typeName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            // Нижняя часть с информацией
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Филиал #${event.branchId}',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Expanded(
                      child: Text(
                        shortDesc,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<String> _getTypeName(int typeId) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('types')
          .doc(typeId.toString())
          .get();

      if (doc.exists) {
        final data = doc.data();
        if (data != null && data.containsKey('name')) {
          return data['name'] as String;
        }
      }

      // Если документ не найден, возвращаем название по умолчанию
      return _getDefaultTypeName(typeId);
    } on FirebaseException catch (e) {
      print('Ошибка Firestore для типа $typeId: ${e.code} - ${e.message}');

      // Временно возвращаем стандартные названия для демо
      return _getDefaultTypeName(typeId);
    } catch (e) {
      print('Неизвестная ошибка для типа $typeId: $e');
      return _getDefaultTypeName(typeId);
    }
  }

  // Временное решение для демонстрации
  String _getDefaultTypeName(int typeId) {
    // Словарь типов мероприятий для демо
    const typeNames = {
      1: 'Концерт',
      2: 'Выставка',
      3: 'Спектакль',
      4: 'Мастер-класс',
      5: 'Лекция',
      6: 'Фестиваль',
      7: 'Кинопоказ',
      8: 'Встреча',
    };

    return typeNames[typeId] ?? 'Мероприятие';
  }

  Widget _placeholderImage() {
    return const Center(
      child: Icon(Icons.event, size: 60, color: AppColors.primary),
    );
  }
}
