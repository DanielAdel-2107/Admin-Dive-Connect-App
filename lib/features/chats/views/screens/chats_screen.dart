import 'package:dive_admin/core/utilies/sizes/sized_config.dart';
import 'package:dive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:dive_admin/features/trips_requests/views/widgets/custom_tab_bar.dart';
import 'package:flutter/material.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Messages', style: AppTextStyles.title20WhiteBold),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ChatsScreenBody(),
    );
  }
}

class ChatsScreenBody extends StatelessWidget {
  const ChatsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          CustomTabBar(
            tabs: ["Users", "Divers"],
          ),

          SizedBox(height: SizeConfig.height * 0.01),
          // Search Bar
          CustomTextFormField(
            hintText: "search messages...",

          ),
          SizedBox(height: SizeConfig.height * 0.01),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: TabBarView(
                children: [
                  // Users Chat List
                  _buildChatList(isDivers: false),

                  // Divers Chat List
                  _buildChatList(isDivers: true),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatList({required bool isDivers}) {
    // Sample chat data
    final chats = [
      {
        'name': isDivers ? 'Ahmed Diver' : 'Mohamed User',
        'lastMessage': isDivers
            ? 'See you at the dive site!'
            : 'When is our next meeting?',
        'time': '10:30 AM',
        'unread': isDivers ? 2 : 0,
        'avatar': isDivers
            ? 'https://randomuser.me/api/portraits/men/1.jpg'
            : 'https://randomuser.me/api/portraits/women/1.jpg',
        'isOnline': isDivers ? true : false,
      },
      {
        'name': isDivers ? 'Sara Diver' : 'Layla User',
        'lastMessage': isDivers
            ? 'Check out these coral photos!'
            : 'I sent you the documents',
        'time': 'Yesterday',
        'unread': 0,
        'avatar': isDivers
            ? 'https://randomuser.me/api/portraits/women/2.jpg'
            : 'https://randomuser.me/api/portraits/women/3.jpg',
        'isOnline': false,
      },
      {
        'name': isDivers ? 'Youssef Instructor' : 'Omar Admin',
        'lastMessage':
            isDivers ? 'Your certification is ready' : 'System update required',
        'time': '2 days ago',
        'unread': isDivers ? 5 : 1,
        'avatar': isDivers
            ? 'https://randomuser.me/api/portraits/men/3.jpg'
            : 'https://randomuser.me/api/portraits/men/4.jpg',
        'isOnline': true,
      },
    ];

    return ListView.separated(
      padding: EdgeInsets.only(
        top: SizeConfig.height * 0.02,
        left: SizeConfig.width * 0.04,
        right: SizeConfig.width * 0.04,
      ),
      itemCount: chats.length,
      separatorBuilder: (context, index) => Divider(
        color: Colors.white.withOpacity(0.1),
        indent: SizeConfig.width * 0.15,
      ),
      itemBuilder: (context, index) {
        final chat = chats[index];
        return _buildChatItem(chat);
      },
    );
  }

  Widget _buildChatItem(Map<String, dynamic> chat) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: SizeConfig.height * 0.005),
      leading: Stack(
        children: [
          CircleAvatar(
            radius: SizeConfig.width * 0.06,
            backgroundImage: NetworkImage(chat['avatar']),
          ),
          if (chat['isOnline'])
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: SizeConfig.width * 0.025,
                height: SizeConfig.width * 0.025,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
              ),
            ),
        ],
      ),
      title: Text(
        chat['name'],
        style: AppTextStyles.title16White500.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        chat['lastMessage'],
        style: AppTextStyles.title14White400.copyWith(
          color: Colors.white.withOpacity(0.7),
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            chat['time'],
            style: AppTextStyles.title12WhiteBold.copyWith(
              color: Colors.white.withOpacity(0.6),
            ),
          ),
          if (chat['unread'] > 0)
            Container(
              padding: EdgeInsets.all(SizeConfig.width * 0.015),
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                shape: BoxShape.circle,
              ),
              child: Text(
                chat['unread'].toString(),
                style: AppTextStyles.title12WhiteBold,
              ),
            ),
        ],
      ),
      onTap: () {
        // Navigate to chat screen
      },
    );
  }
}

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.onChanged,
  });
  final String hintText;
  final Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextField(
        onChanged: onChanged,
        cursorColor: Colors.white,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
          prefixIcon:
              Icon(Icons.search, color: Colors.white.withOpacity(0.6)),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.04,
            vertical: SizeConfig.height * 0.015,
          ),
        ),
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}
