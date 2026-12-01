import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of two posts.
// TODO: Post 1 is YOUR post. Replace 'Your Name' with your own name
// and write your own post text.
// TODO: Post 2 is by a CLASSMATE you pick. Replace "Classmate's Name"
// with their name and write their post text.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.avatarAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? avatarAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Charleymagne Louise Jugueta',
      date: 'October 11',
      text: 'Charley ng Dasma',
      likes: 100,
      imageAsset: null,
      avatarAsset: 'assets/images/avatar.jpg',
    ),
    Post(
      authorName: "Mark Labayne",
      date: 'December 2',
      text: 'Sofia the First ng Magat Salamat',
      likes: 200,
      imageAsset: 'assets/images/post_image.jpg',
      avatarAsset: 'assets/images/avatar_classmate.jpg',
    ),
    Post(
      authorName: 'Rene Baterbonia',
      date: 'January 14',
      text: 'Me and my jowa wah',
      likes: 45,
      imageAsset: 'assets/images/post_rene.jpg',
      avatarAsset: 'assets/images/avatar_rene.jpg',
    ),
    Post(
      authorName: 'Uncle Dags',
      date: 'December 14',
      text: 'd2 lng aq sa imburnal ,, nagsisil0s...',
      likes: 12,
      imageAsset: null,
      avatarAsset: 'assets/images/avatar_uncledags.jpg',
    ),
    Post(
      authorName: 'Ariana Grande',
      date: 'December 19',
      text:
          'lf: kambing\nnaghahanap po ng 2 kambing\npaki kol na lang po\nptpa po admin. thx',
      likes: 78,
      imageAsset: null,
      avatarAsset: 'assets/images/avatar_ariana.jpg',
    ),
    Post(
      authorName: 'Bugoy na Kuykoy',
      date: 'September 5',
      text: 'bandang huli pamilya mo parin totulong sayo hindi si uncle dags',
      likes: 33,
      imageAsset: null,
      avatarAsset: 'assets/images/avatar_bugoy.jpg',
    ),
    Post(
      authorName: 'Zeinab Harake Parks',
      date: 'June 15',
      text: 'Focus sa goal wag sa asshole',
      likes: 60,
      imageAsset: 'assets/images/post_zeinab.jpg',
      avatarAsset: 'assets/images/avatar_zeinab.jpg',
    ),
    Post(
      authorName: 'Angelica Yulo',
      date: 'December 5',
      text: '#AngelicaFoundHerRaytone with Rovelyn Baterbonia',
      likes: 21,
      imageAsset: 'assets/images/post_angelica.jpg',
      avatarAsset: 'assets/images/avatar_angelica.jpg',
    ),
    Post(
      authorName: 'Jake Zyrus',
      date: 'December 6',
      text: 'hapdi at kirot',
      likes: 150,
      imageAsset: 'assets/images/post_jake.jpg',
      avatarAsset: 'assets/images/avatar_jake.jpg',
    ),
    Post(
      authorName: 'Bato Dela Rosa',
      date: 'December 6',
      text: 'ibalik niu c yatats digs',
      likes: 90,
      imageAsset: 'assets/images/post_bato.jpg',
      avatarAsset: 'assets/images/avatar_bato.png',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
