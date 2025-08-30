import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';

class NotificationPage extends ConsumerStatefulWidget {
  const NotificationPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _NotificationPageState();
}

class _NotificationPageState extends ConsumerState<NotificationPage> {
  final List<NotifyList> notifyItems = [
    NotifyList(
      imagePath: 'assets/images/ic_notify_logo.png',
      title: 'Where does it come from 🎉',
      subtitle: 'You’ve got a new match waiting to connect with you. Start a conversation!',
      timestamp: DateTime.now(),
    ),
    NotifyList(
      imagePath: 'assets/images/ic_notify_logo.png',
      title: 'Why do we use it 💌 ',
      subtitle: 'Don’t leave them hanging! You have unread messages from your matches.',
      timestamp: DateTime.now(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        children: [
          Row(
            children: [
              90.horizontalSpace,
              Text(
                textAlign: TextAlign.center,
                'Notification',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: MalakColors.primary,
                ),
              ),
              80.horizontalSpace,
              InkWell(
                onTap: () {
                  context.pop();
                },
                child: Image.asset('assets/images/ic_cross.png', height: 14.h, width: 14.w),
              ),
            ],
          ),
          24.verticalSpace,
          Row(
            children: [
              Expanded(child: Divider(color: Color(0xFFE8E6EA), thickness: 1)),
              15.horizontalSpace,
              Text(
                'Today',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MalakColors.chatContainer,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              15.horizontalSpace,
              Expanded(child: Divider(color: Color(0xFFE8E6EA), thickness: 1)),
            ],
          ),
          24.verticalSpace,
          ListView.separated(
            shrinkWrap: true,
            itemCount: notifyItems.length,
            separatorBuilder:
                (context, index) => Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Divider(color: Color(0xFFE8E6EA), thickness: 1),
                ),
            itemBuilder: (context, index) {
              final item = notifyItems[index];
              return NotifyList(
                imagePath: item.imagePath,
                title: item.title,
                subtitle: item.subtitle,
                timestamp: item.timestamp,
              );
            },
          ),
        ],
      ),
    );
  }
}

class NotifyList extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final DateTime timestamp;

  const NotifyList({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.timestamp,
  });

  String _formatTimestamp(DateTime dt) {
    int hour = dt.hour;
    final min = dt.minute.toString().padLeft(2, '0');
    final ampm = hour >= 12 ? 'PM' : 'AM';
    hour = hour % 12;
    if (hour == 0) hour = 12;
    return '${hour.toString().padLeft(2, '0')}:$min $ampm';
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(imagePath, height: 56.h, width: 56.w),
        16.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: MalakColors.primary,
                ),
              ),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: MalakColors.textOnSecondary,
                ),
              ),
              Text(
                _formatTimestamp(timestamp),
                style: TextStyle(color: Color(0xFF6C727F), fontSize: 12.sp),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
