// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:malak/core/utils/async_widget.dart';
// import 'package:malak/core/utils/colors.dart';
// import 'package:malak/core/utils/navigation.dart';
// import 'package:malak/core/utils/showbottomsheet.dart';
// import 'package:malak/features/home_features/pages/home_pages/chat_detail_page.dart';
// import 'package:malak/features/home_features/pages/home_pages/chat_page.dart';
// import 'package:malak/features/home_features/pages/home_pages/new_chat.dart';
// import 'package:malak/features/home_features/provider/get_groups.dart';
// import 'package:timeago/timeago.dart' as timeago;

// class GroupListPage extends ConsumerStatefulWidget {
//   const GroupListPage({super.key});

//   @override
//   ConsumerState<ConsumerStatefulWidget> createState() => _GroupListPageState();
// }

// class _GroupListPageState extends ConsumerState<GroupListPage> {
//   final TextEditingController searchController = TextEditingController();
//   String searchQuery = "";

//   // final List<MessageItemWidget> MessageItems = [
//   //   MessageItemWidget(
//   //     showUnreadCount: true,
//   //     name: 'Daily Verses',
//   //     message: 'Awesome!',
//   //     time: 'Today, 12:53 PM',
//   //     profileImage: 'assets/images/ic_pic.png',
//   //     unreadCount: 2,
//   //     showStatusIcon: true,
//   //     isSingle: false,
//   //   ),
//   //   MessageItemWidget(
//   //     showUnreadCount: true,
//   //     name: 'Emma Watson',
//   //     message: 'Let’s catch up soon.',
//   //     time: 'Yesterday, 8:30 PM',
//   //     profileImage: 'assets/images/ic_frame1.png',
//   //     unreadCount: 4,
//   //     showStatusIcon: false,
//   //     isSingle: true,
//   //   ),
//   //   MessageItemWidget(
//   //     showUnreadCount: false,
//   //     name: 'Nafisa Gitari',
//   //     message: 'Let’s catch up soon.',
//   //     time: 'Yesterday, 8:30 PM',
//   //     profileImage: 'assets/images/ic_frame11.png',
//   //     unreadCount: 0,
//   //     showStatusIcon: false,
//   //     isSingle: true,
//   //   ),
//   //   MessageItemWidget(
//   //     showUnreadCount: false,
//   //     name: 'Midala Huera',
//   //     message: 'Let’s catch up soon.',
//   //     time: 'Yesterday, 8:30 PM',
//   //     profileImage: 'assets/images/ic_frame111.png',
//   //     unreadCount: 0,
//   //     showStatusIcon: false,
//   //     isSingle: true,
//   //   ),
//   //   MessageItemWidget(
//   //     showUnreadCount: true,
//   //     name: 'Athalia Putri',
//   //     message: 'Let’s catch up soon.',
//   //     time: 'Yesterday, 8:30 PM',
//   //     profileImage: 'assets/images/ic_frame12.png',
//   //     unreadCount: 4,
//   //     showStatusIcon: true,
//   //     isSingle: true,
//   //   ),
//   //   MessageItemWidget(
//   //     showUnreadCount: false,
//   //     name: 'Salsabila Akira',
//   //     message: 'Let’s catch up soon.',
//   //     time: '8:30 PM',
//   //     profileImage: 'assets/images/ic_frame1122.png',
//   //     unreadCount: 0,
//   //     showStatusIcon: false,
//   //     isSingle: true,
//   //   ),
//   // ];
//   final FocusNode _focusNode = FocusNode();

//   @override
//   void dispose() {
//     super.dispose();
//     searchController.dispose();
//     _focusNode.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final groups = ref.watch(getGroupsProvider);

//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: AsyncWidget(
//           value: groups,
//           data: (data) {
//             final users = data.groups;
//             final filteredMessages =
//                 users!
//                     .where(
//                       (messageItem) =>
//                           messageItem.name!.toLowerCase().contains(searchQuery.toLowerCase()),
//                     )
//                     .toList();
//             return Column(
//               children: [
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 24),
//                   width: double.infinity,
//                   height: MediaQuery.of(context).size.height / 2.9,
//                   decoration: BoxDecoration(gradient: MalakColors.primaryGradient),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       68.verticalSpace,
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             "Chats",
//                             style: TextStyle(
//                               fontSize: 24.sp,
//                               fontWeight: FontWeight.w700,
//                               color: MalakColors.primary,
//                             ),
//                           ),
//                           InkWell(
//                             onTap: () {
//                               ShowBottomDynamicSheet().showDynamicBottomSheet(context, NewChat());
//                             },
//                             child: Image.asset(
//                               "assets/images/ic_add_icon.png",
//                               height: 27.h,
//                               width: 27.w,
//                             ),
//                           ),
//                         ],
//                       ),
//                       16.verticalSpace,
//                       TextFormField(
//                         onTapOutside: (event) {
//                           _focusNode.unfocus();
//                         },
//                         focusNode: _focusNode,
//                         textInputAction: TextInputAction.done,
//                         controller: searchController,
//                         onChanged: (value) {
//                           if (mounted) {
//                             setState(() {
//                               searchQuery = value;
//                             });
//                           }
//                         },
//                         cursorColor: MalakColors.primary,
//                         style: TextStyle(fontSize: 16.sp, color: MalakColors.primary),
//                         decoration: InputDecoration(
//                           fillColor: Colors.white,
//                           prefixIcon: Padding(
//                             padding: EdgeInsets.all(10),
//                             child: Image.asset(
//                               'assets/images/ic_search_icon.png',
//                               height: 8,
//                               width: 8,
//                             ),
//                           ),
//                           suffixIcon:
//                               searchController.text.isNotEmpty
//                                   ? IconButton(
//                                     icon: Icon(Icons.clear),
//                                     onPressed: () {
//                                       searchController.clear();
//                                       if (mounted) {
//                                         setState(() {
//                                           searchQuery = '';
//                                         });
//                                       }
//                                       _focusNode.unfocus();
//                                     },
//                                   )
//                                   : null,
//                           hintText: 'Search',
//                           hintStyle: TextStyle(
//                             fontSize: 16.sp,
//                             fontWeight: FontWeight.w600,
//                             color: MalakColors.textOnPrimary,
//                           ),
//                         ),
//                       ),

//                       20.verticalSpace,
//                       DynamicChipExample(),
//                     ],
//                   ),
//                 ),
//                 20.verticalSpace,
//                 Expanded(
//                   child: Transform.translate(
//                     offset: const Offset(0, -30),
//                     child: Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(horizontal: 24),
//                       decoration: const BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(30),
//                           topRight: Radius.circular(30),
//                         ),
//                       ),
//                       child: ListView.separated(
//                         padding: EdgeInsets.symmetric(vertical: 5),
//                         shrinkWrap: true,
//                         itemBuilder: (context, index) {
//                           final message = filteredMessages[index];
//                           return InkWell(
//                             onTap: () {
//                               context.navigateTo(ChatDetailPage());
//                             },
//                             child: MessageItemWidget(
//                               name: message.name ?? '',
//                               // message: message.lastMessage ?? '',
//                               time: timeago.format(message.createdAt ?? DateTime.now()),
//                               // unreadCount: message.unreadCount ?? 0,
//                               // showUnreadCount:
//                               //     message.unreadCount != null && message.unreadCount! > 0,
//                               profileImage: message.profilePicture ?? '',
//                               // showStatusIcon: message.showStatusIcon ?? false,
//                               // isSingle: message.isSingle ?? false,
//                             ),
//                           );
//                         },
//                         separatorBuilder: (BuildContext context, int index) {
//                           return Divider(color: Color(0xFFE2E2E2), thickness: 1, height: 1);
//                         },
//                         itemCount: filteredMessages.length,
//                       ),
//                       //  ListView.separated(
//                       //   padding: EdgeInsets.symmetric(vertical: 5),
//                       //   shrinkWrap: true,
//                       //   itemBuilder: (context, index) {
//                       //     final message = filteredMessages[index];
//                       //     return InkWell(
//                       //       onTap: () {
//                       //         if (message.isSingle == true) {
//                       //           context.navigateTo(SingleChatPage());
//                       //         } else {
//                       //           context.navigateTo(ChatDetailPage());
//                       //         }
//                       //       },
//                       //       child: filteredMessages[index],
//                       //     );
//                       //   },
//                       //   separatorBuilder: (BuildContext context, int index) {
//                       //     return Divider(color: Color(0xFFE2E2E2), thickness: 1, height: 1);
//                       //   },
//                       //   itemCount: filteredMessages.length,
//                       // ),
//                     ),
//                   ),
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
