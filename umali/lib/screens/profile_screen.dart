import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:umali/constant.dart';
import 'package:umali/widget/custom_text.dart';
import 'package:umali/widget/newsfeed_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  static const String _profileAsset = 'assets/images/suki1.webp';
  static const String _coverAsset = 'assets/images/elise.webp';

  static const List<Map<String, Object>> _postsData = [
    {
      'userName': 'Jushell Umali',
      'postContent': 'goodmorning.',
      'date': 'Today at 10:30 AM',
      'numOfLikes': 300000,
    },
    {
      'userName': 'Jushell Umali',
      'postContent': 'im so stressed.',
      'date': 'Yesterday at 3:45 PM',
      'numOfLikes': 500000,
    },
  ];

  static const List<Map<String, String>> _aboutData = [
    {
      'name': 'Work',
      'post': 'Mobile Development Student',
      'description': 'Creating mobile applications with Flutter.',
    },
    {
      'name': 'Education',
      'post': 'Information Technology',
      'description': 'Studying at a university in the Philippines.',
    },
  ];

  static const List<String> _photoAssets = [
    'assets/images/jush.jpg',
    'assets/images/shane.jpg',
    'assets/images/ica.jpg',
    'assets/images/tanya.jpg',
  ];

  bool _isFollowing = false;
  int _selectedTabIndex = 0;

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  double _tabHeight(BuildContext context) {
    if (_selectedTabIndex == 1) return 260;
    if (_selectedTabIndex == 2) {
      final width = (MediaQuery.sizeOf(context).width - 50) / 2;
      return (width * 1.25 * 2) + 30;
    }
    return 420;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: ScreenUtil().setHeight(200),
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(_coverAsset),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -50,
                  left: ScreenUtil().setWidth(20),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                    ),
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundImage: const AssetImage(_profileAsset),
                        ),
                        GestureDetector(
                          onTap: () => _showMessage(
                            'Profile photo editing is coming soon',
                          ),
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(55)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Jushell Umali',
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(10)),
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 6,
                    children: [
                      CustomText(
                        text: '9.7M',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: 'Followers',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.grey,
                      ),
                      const Icon(Icons.circle, size: 5, color: Colors.grey),
                      CustomText(
                        text: '0',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomText(
                        text: 'Following',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.grey,
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(10)),
                  Row(
                    children: [
                      CustomButton(
                        buttonName: _isFollowing ? 'Following' : 'Follow',
                        fontColor: _isFollowing ? fbPrimary : Colors.black,
                        outlineColor: fbPrimary,
                        onPressed: () =>
                            setState(() => _isFollowing = !_isFollowing),
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      CustomButton(
                        buttonName: 'Message',
                        onPressed: () =>
                            _showMessage('Messaging is coming soon'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            TabBar(
              labelColor: fbPrimary,
              indicatorColor: fbPrimary,
              onTap: (index) => setState(() => _selectedTabIndex = index),
              tabs: const [
                Tab(text: 'Posts'),
                Tab(text: 'About'),
                Tab(text: 'Photos'),
              ],
            ),
            SizedBox(
              height: _tabHeight(context),
              child: TabBarView(children: [_posts(), _about(), _photos()]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 8),
      children: _postsData
          .map(
            (post) => NewsfeedCard(
              userName: post['userName'] as String,
              postContent: post['postContent'] as String,
              date: post['date'] as String,
              numOfLikes: post['numOfLikes'] as int,
              hasImage: false,
            ),
          )
          .toList(),
    );
  }

  Widget _about() {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      children: _aboutData
          .map(
            (info) => Card(
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: fbLightPrimary,
                  child: Icon(Icons.info_outline, color: fbPrimary),
                ),
                title: CustomText(
                  text: info['name']!,
                  fontSize: 14,
                  color: fbDarkPrimary,
                  fontWeight: FontWeight.bold,
                ),
                subtitle: Text('${info['post']}\n${info['description']}'),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _photos() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemCount: _photoAssets.length,
      itemBuilder: (context, index) => ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          _photoAssets[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const ColoredBox(
            color: fbLightPrimary,
            child: Icon(Icons.broken_image_outlined, color: fbPrimary),
          ),
        ),
      ),
    );
  }
}
