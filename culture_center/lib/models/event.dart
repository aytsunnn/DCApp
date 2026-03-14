import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  final String id;
  final String title;
  final String description;
  final DateTime eventDate;     // event_date
  final int duration;
  final String photoUrl;        // photo_url
  final String ticketUrl;       // ticket_url
  final bool isActive;
  final int branchId;           // branch_id
  final int typeId;             // type_id

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.eventDate,
    required this.duration,
    required this.photoUrl,
    required this.ticketUrl,
    required this.isActive,
    required this.branchId,
    required this.typeId,
  });

  factory Event.fromFirestore(Map<String, dynamic> data, String id) {
    return Event(
      id: id,
      title: data['title'] ?? 'Без названия',
      description: data['description'] ?? '',
      eventDate: (data['event_date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      duration: data['duration'] ?? 0,
      photoUrl: data['photo_url'] ?? '',
      ticketUrl: data['ticket_url'] ?? '',
      isActive: data['is_active'] ?? true,
      branchId: data['branch_id'] ?? 0,
      typeId: data['type_id'] ?? 0,
    );
  }
}