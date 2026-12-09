import '../widgets/custom_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> notifications = [
    {
      'name': 'Harry Roque',
      'post': 'a new photo',
      'description': 'Harry shared a photo from the beach.',
      'imageUrl': 'assets/images/harry.jpg',
    },
    {
      'name': 'Mami Oni',
      'post': 'a status',
      'description': 'Mami Oni updated her status.',
      'imageUrl': 'assets/images/avatar.jpg',
    },
    {
      'name': 'Rovelyn Baterbonia',
      'post': 'a video',
      'description': 'Rovelyn uploaded a video.',
      'imageUrl': 'assets/images/rovelyn.png',
    },
    {
      'name': 'Kuya Will',
      'post': 'a comment',
      'description': 'Kuya Will commented on your post.',
    },
    {
      'name': 'Alden Padilla',
      'post': 'a new photo',
      'description': 'Alden added photos to his album.',
    },
    {
      'name': 'Tote Marie',
      'post': 'a status',
      'description': 'Tote Marie is feeling happy today.',
    },
    {
      'name': 'Riva Mae S. Boongaling',
      'post': 'an event',
      'description': 'Riva invited you to her birthday.',
    },
    {
      'name': 'Ernesto Pagsanghan',
      'post': 'a link',
      'description': 'Ernesto shared a news article.',
    },
    {
      'name': 'Rosemarie Tan Pamulaklakin',
      'post': 'a new photo',
      'description': 'Rosemarie changed her profile picture.',
    },
    {
      'name': 'Ian Mark Kamangkang',
      'post': 'a status',
      'description': 'Ian started a new job.',
    },
    {
      'name': 'Regine Velasquez',
      'post': 'a video',
      'description': 'Regine shared a video.',
    },
    {
      'name': 'Beki Pamintuan',
      'post': 'a comment',
      'description': 'Beki replied to your comment.',
    },
    {
      'name': 'Jongkok Santolan',
      'post': 'a new photo',
      'description': 'Jongkok posted a photo.',
    },
    {
      'name': 'Ryzza Mae Dizon',
      'post': 'a status',
      'description': 'Ryzza marked herself safe.',
    },
    {
      'name': 'Jeo Ong',
      'post': 'an event',
      'description': 'Jeo is going to a concert.',
    },
    {
      'name': 'Bahay ni Ayuk',
      'post': 'a link',
      'description': 'Bahay ni Ayuk shared a study tip.',
    },
    {
      'name': 'Tanggol',
      'post': 'a new photo',
      'description': 'Tanggol posted a group photo.',
    },
    {
      'name': 'Sigabo',
      'post': 'a status',
      'description': 'Sigabo is at the gym.',
    },
    {
      'name': 'Coco Martin',
      'post': 'a video',
      'description': 'Coco Martin uploaded a travel vlog.',
    },
    {
      'name': 'Anastasio Barbitero Jr',
      'post': 'a comment',
      'description': 'Anastasio liked your photo.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final n = notifications[index];
          return CustomInformation(
            name: n['name']!,
            post: 'Posted: ${n['post']}',
            description: n['description']!,
            imageUrl: n['imageUrl'],
          );
        },
      ),
    );
  }
}
