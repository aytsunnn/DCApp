import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart'; // для открытия ticket_url

import '../models/event.dart';
import '../core/app_colors.dart';

class EventDetailScreen extends StatelessWidget {
  final Event event;

  const EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd.MM.yyyy в HH:mm');
    final durationText = event.duration > 0 ? '${event.duration} мин' : '';

    return Scaffold(
      appBar: AppBar(
        title: Text(event.title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Большое фото
            if (event.photoUrl.isNotEmpty)
              Image.network(
                event.photoUrl,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _placeholderImage(),
              )
            else
              _placeholderImage(),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Название
                  Text(
                    event.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Дата, время, продолжительность
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        dateFormat.format(event.eventDate),
                        style: const TextStyle(fontSize: 16),
                      ),
                      if (durationText.isNotEmpty) ...[
                        const SizedBox(width: 16),
                        Icon(
                          Icons.timer,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          durationText,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Филиал
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Филиал #${event.branchId}',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Тип
                  Row(
                    children: [
                      Icon(Icons.category, color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Тип #${event.typeId}',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Полное описание
                  const Text(
                    'Описание',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    event.description,
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Кнопки действий
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      if (event.ticketUrl.isNotEmpty)
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.confirmation_number),
                            label: const Text('Купить билет'),
                            onPressed: () async {
                              final url = Uri.parse(event.ticketUrl);
                              if (await canLaunchUrl(url)) {
                                await launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Не удалось открыть ссылку'),
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.star_border),
                          label: const Text('Записаться'),
                          onPressed: () {
                            // TODO: логика записи на мероприятие
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Запись пока в разработке'),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            side: BorderSide(color: AppColors.primary),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Отзыв и викторина
                  OutlinedButton.icon(
                    icon: const Icon(Icons.rate_review),
                    label: const Text('Оставить отзыв'),
                    onPressed: () {
                      // TODO: форма отзыва
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
                  const SizedBox(height: 12),

                  OutlinedButton.icon(
                    icon: const Icon(Icons.quiz),
                    label: const Text('Пройти викторину и получить баллы'),
                    onPressed: () {
                      // TODO: экран викторины
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholderImage() {
    return Container(
      height: 250,
      color: AppColors.primary.withOpacity(0.15),
      child: const Center(
        child: Icon(Icons.event, size: 100, color: AppColors.primary),
      ),
    );
  }
}
