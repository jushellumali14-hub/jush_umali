import 'package:flutter/material.dart';
import 'package:umali/widget/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const List<Map<String, Object?>> posts = [
    {
      'userName': 'Jushell Umali',
      'date': 'November 27, 2026',
      'postContent': 'Hi guys!.',
      'numOfLikes': 500000,
      'hasImage': true,
      'imagePath': 'assets/images/jush.jpg',
    },
    {
      'userName': 'Shane Rose Estacio',
      'date': '2 hours ago',
      'postContent': "Let's dance, guys!",
      'numOfLikes': 350000,
      'hasImage': true,
      'imagePath': 'assets/images/shane.jpg',
    },
    {
      'userName': 'Ica Guevarra',
      'date': 'November 24, 2026',
      'postContent': 'A selfie while coding and taking a study break.',
      'numOfLikes': 260000,
      'hasImage': true,
      'imagePath': 'assets/images/ica.jpg',
    },
    {
      'userName': 'Tanya Febrero',
      'date': 'November 23, 2026',
      'postContent':
          'Happy weekend everyone! Catching up on our Flutter lab activity.',
      'numOfLikes': 300000,
      'hasImage': true,
      'imagePath': 'assets/images/tanya.jpg',
    },
    {
      'userName': 'Jushell Umali',
      'date': 'Yesterday',
      'postContent':
          'Finished a new Flutter layout and shared it with the team.',
      'numOfLikes': 8200000,
      'hasImage': false,
      'imagePath': 'assets/images/suki1.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsfeedCard(
          userName: post['userName'] as String,
          date: post['date'] as String,
          postContent: post['postContent'] as String,
          numOfLikes: post['numOfLikes'] as int,
          hasImage: post['hasImage'] as bool,
          imagePath: post['imagePath'] as String?,
        );
      },
    );
  }
}
