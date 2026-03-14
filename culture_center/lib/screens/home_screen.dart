import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/firestore_service.dart';
import '../widgets/event_card.dart'; // ← импорт карточки
import '../core/app_colors.dart';
import 'events_screen.dart';
import '../services/auth_service.dart';
import '../models/event.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestore = Provider.of<FirestoreService>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Красногвардейский центр культуры'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Provider.of<AuthService>(context, listen: false).signOut();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: AppColors.primary,
              child: const Text(
                'СОЗДАЕМ КУЛЬТУРНУЮ РЕАЛЬНОСТЬ',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Ближайшие мероприятия',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const EventsScreen()),
                      );
                    },
                    child: const Text(
                      'все',
                      style: TextStyle(color: AppColors.primary),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(
              height: 260,
              child: StreamBuilder<List<Event>>(
                stream: firestore.getEventsStream(),
                builder: (context, snapshot) {
                  print('StreamBuilder состояние: ${snapshot.connectionState}');
                  print(
                    'hasData: ${snapshot.hasData}, данные: ${snapshot.data?.length ?? "null"}',
                  );

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Ошибка: ${snapshot.error}'));
                  }

                  final events = snapshot.data ?? [];
                  print('Получено событий для отображения: ${events.length}');
                  final displayEvents = events.take(10).toList();

                  if (displayEvents.isEmpty) {
                    return const Center(child: Text('Мероприятий пока нет'));
                  }

                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: displayEvents.length,
                    itemBuilder: (context, index) {
                      final event = displayEvents[index];
                      return EventCard(event: event);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
