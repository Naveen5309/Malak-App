import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:malak/core/utils/async_widget.dart';
import 'package:malak/core/utils/baseUrl.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/network_image.dart';
import 'package:malak/core/utils/showbottomsheet.dart';
import 'package:malak/core/utils/timeago.dart';
import 'package:malak/features/home_features/messages/model/get_group_chats.dart';
import 'package:malak/features/home_features/messages/model/get_single_chat_messages.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';
import 'package:malak/features/home_features/messages/notifier/provider/pagination_all_single_chats.dart';
import 'package:malak/features/home_features/messages/notifier/provider/pagination_groups.dart';
import 'package:malak/features/home_features/messages/view/chat_detail_page.dart';
import 'package:malak/features/home_features/messages/view/new_chat.dart';
import 'package:malak/features/home_features/messages/view/single_chat_page.dart';

class UnifiedChatItem {
  final int? memberCount;
  final String id;
  final String name;
  final String? profileImage;
  final String? lastMessage;
  final DateTime? createdAt;
  final bool isGroup;
  final int? unreadCount;
  final int? sharedTag;

  UnifiedChatItem({
    this.memberCount,
    required this.id,
    required this.name,
    this.profileImage,
    this.lastMessage,
    this.createdAt,
    required this.isGroup,
    this.unreadCount,
    this.sharedTag,
  });
}

class ChatPage extends ConsumerStatefulWidget {
  const ChatPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChatPageState();
}

class _ChatPageState extends ConsumerState<ChatPage> {
  final TextEditingController searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();
  
  String searchQuery = "";
  String selectedFilter = 'All';
  String selectedTagFilter = 'Shared by me';
  bool isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    searchController.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      _loadMoreData();
    }
  }

  void updateFilter(String filter) {
    if (mounted) {
      setState(() {
        selectedFilter = filter;
      });
    }
  }

  void updateTagFilter(String filter) {
    if (mounted) {
      setState(() {
        selectedTagFilter = filter;
      });
    }
  }

  List<UnifiedChatItem> _combineAndFilterData({
    required PaginationResponse<Groups>? groupChats,
    required PaginationResponse<Info>? singleChats,
  }) {
    List<UnifiedChatItem> allChats = [];

    // Add group chats
    if (groupChats != null) {
      for (var group in groupChats.data) {
        allChats.add(
          UnifiedChatItem(
            memberCount: group.memberCount,
            id: group.groupId?.toString() ?? '',
            name: group.groupName ?? '',
            profileImage: group.groupPicture,
            lastMessage: group.latestMessage?.message,
            createdAt: group.createdAt,
            isGroup: true,
            unreadCount: group.unreadCount,
            sharedTag: group.sharedTag,
          ),
        );
      }
    }

    // Add single chats
    if (singleChats != null) {
      for (var chat in singleChats.data) {
        allChats.add(
          UnifiedChatItem(
            id: chat.withUserId?.toString() ?? '',
            name: chat.withUserName ?? '',
            profileImage: chat.withUserPicture,
            lastMessage: chat.latestMessage?.message,
            createdAt: chat.createdAt,
            isGroup: false,
            unreadCount: chat.unreadCount,
            sharedTag: chat.sharedTag,
          ),
        );
      }
    }

    // Sort by creation date (newest first)
    allChats.sort((a, b) {
      final dateA = a.createdAt ?? DateTime.now();
      final dateB = b.createdAt ?? DateTime.now();
      return dateB.compareTo(dateA);
    });

    // Filter by category
    List<UnifiedChatItem> filteredByCategory = [];
    switch (selectedFilter) {
      case 'All':
        filteredByCategory = allChats;
        break;
      case 'Groups':
        filteredByCategory = allChats.where((item) => item.isGroup).toList();
        break;
      case 'People':
        filteredByCategory = allChats.where((item) => !item.isGroup).toList();
        break;
      default:
        filteredByCategory = allChats;
    }

    // Apply tag filter
    if (selectedFilter != 'All' && selectedTagFilter != 'All') {
      filteredByCategory = filteredByCategory.where((item) {
        final tag = item.sharedTag ?? -1;
        if (selectedTagFilter == 'Shared by me') {
          return tag == 1;
        } else if (selectedTagFilter == 'Shared by others') {
          return tag == 0;
        }
        return true;
      }).toList();
    }

    // Filter by search query
    if (searchQuery.isNotEmpty) {
      filteredByCategory = filteredByCategory
          .where(
            (item) =>
                item.name.toLowerCase().contains(searchQuery.toLowerCase()),
          )
          .toList();
    }

    return filteredByCategory;
  }

  Future<void> _loadMoreData() async {
    if (isLoadingMore) return;

    setState(() {
      isLoadingMore = true;
    });

    try {
      final groupChatsNotifier = ref.read(getAllGroupsNotifierProvider.notifier);
      final singleChatsNotifier = ref.read(getAllSingleChatsNotifierProvider.notifier);

      // Load more from both APIs concurrently
      await Future.wait([
        if (groupChatsNotifier.canLoadMore()) groupChatsNotifier.loadMore(),
        if (singleChatsNotifier.canLoadMore()) singleChatsNotifier.loadMore(),
      ]);
    } catch (e) {
      print('Error loading more data: $e');
    } finally {
      setState(() {
        isLoadingMore = false;
      });
    }
  }

  Future<void> _refreshData() async {
    ref.invalidate(getAllGroupsNotifierProvider);
    ref.invalidate(getAllSingleChatsNotifierProvider);
  }

  @override
  Widget build(BuildContext context) {
    final groupChats = ref.watch(getAllGroupsNotifierProvider);
    final singleChats = ref.watch(getAllSingleChatsNotifierProvider);

    final isLoading = groupChats.isLoading || singleChats.isLoading;
    final hasError = groupChats.hasError || singleChats.hasError;

    if (isLoading && !groupChats.hasValue && !singleChats.hasValue) {
      return const Center(child: CircularProgressIndicator());
    }

    if (hasError && !groupChats.hasValue && !singleChats.hasValue) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Error loading chats'),
            ElevatedButton(
              onPressed: _refreshData,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final groupChatData = groupChats.value;
    final singleChatData = singleChats.value;

    final filteredMessages = _combineAndFilterData(
      groupChats: groupChatData,
      singleChats: singleChatData,
    );

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // Header Container
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24),
              width: double.infinity,
              height: MediaQuery.of(context).size.height / 2.9,
              decoration: BoxDecoration(
                gradient: MalakColors.primaryGradient,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  68.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Chats",
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          color: MalakColors.primary,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          ShowBottomDynamicSheet().showDynamicBottomSheet(
                            context,
                            NewChat(),
                          );
                        },
                        child: Image.asset(
                          "assets/images/ic_add_icon.png",
                          height: 27.h,
                          width: 27.w,
                        ),
                      ),
                    ],
                  ),
                  16.verticalSpace,
                  TextFormField(
                    onTapOutside: (event) => _focusNode.unfocus(),
                    focusNode: _focusNode,
                    textInputAction: TextInputAction.done,
                    controller: searchController,
                    onChanged: (value) {
                      if (mounted) {
                        setState(() {
                          searchQuery = value;
                        });
                      }
                    },
                    cursorColor: MalakColors.primary,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: MalakColors.primary,
                    ),
                    decoration: InputDecoration(
                      fillColor: Colors.white,
                      prefixIcon: Padding(
                        padding: EdgeInsets.all(10),
                        child: Image.asset(
                          'assets/images/ic_search_icon.png',
                          height: 8,
                          width: 8,
                        ),
                      ),
                      suffixIcon: searchController.text.isNotEmpty
                          ? IconButton(
                              icon: Icon(Icons.clear),
                              onPressed: () {
                                searchController.clear();
                                if (mounted) {
                                  setState(() {
                                    searchQuery = '';
                                  });
                                }
                                _focusNode.unfocus();
                              },
                            )
                          : null,
                      hintText: 'Search',
                      hintStyle: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: MalakColors.textOnPrimary,
                      ),
                    ),
                  ),
                  20.verticalSpace,
                  DynamicChipExample(
                    selectedTagFilter: selectedTagFilter,
                    onTagFilterChanged: updateTagFilter,
                    selectedFilter: selectedFilter,
                    onFilterChanged: updateFilter,
                  ),
                ],
              ),
            ),
            20.verticalSpace,
            // Content Container
            Expanded(
              child: Transform.translate(
                offset: const Offset(0, -38),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: RefreshIndicator(
                    color: MalakColors.primary,
                    onRefresh: _refreshData,
                    child: filteredMessages.isEmpty
                        ? const Center(child: Text("No chats found"))
                        : ListView.separated(
                            controller: _scrollController,
                            itemCount: filteredMessages.length + (isLoadingMore ? 1 : 0),
                            separatorBuilder: (context, index) => const Divider(
                              color: Color(0xFFE2E2E2),
                              thickness: 1,
                              height: 1,
                            ),
                            itemBuilder: (context, index) {
                              if (index == filteredMessages.length) {
                                return const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 16),
                                  child: Center(child: LoadingWidget()),
                                );
                              }

                              final chatItem = filteredMessages[index];
                              return InkWell(
                                onTap: () {
                                  if (chatItem.isGroup) {
                                    context.navigateTo(
                                      ChatDetailPage(groupId: chatItem.id),
                                    );
                                  } else {
                                    context.navigateTo(
                                      SingleChatPage(
                                        userId: int.tryParse(chatItem.id) ?? 0,
                                        name: chatItem.name,
                                        profilePicture: chatItem.profileImage ?? '',
                                      ),
                                    );
                                  }
                                },
                                child: MessageItemWidget(
                                  name: chatItem.name,
                                  message: chatItem.isGroup
                                      ? "${(chatItem.memberCount?.toString() ?? '')} members"
                                      : '1 member',
                                  time: formatMessageTime(
                                    chatItem.createdAt ?? DateTime.now(),
                                  ),
                                  unreadCount: chatItem.unreadCount,
                                  showUnreadCount: (chatItem.unreadCount ?? 0) > 0,
                                  profileImage: chatItem.profileImage,
                                  showStatusIcon: false,
                                  isSingle: !chatItem.isGroup,
                                ),
                              );
                            },
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Your existing DynamicChipExample and MessageItemWidget classes remain the same
class DynamicChipExample extends StatefulWidget {
  final String selectedFilter;
  final String selectedTagFilter;
  final Function(String) onFilterChanged;
  final Function(String) onTagFilterChanged;

  const DynamicChipExample({
    Key? key,
    required this.selectedFilter,
    required this.selectedTagFilter,
    required this.onFilterChanged,
    required this.onTagFilterChanged,
  }) : super(key: key);

  @override
  _DynamicChipExampleState createState() => _DynamicChipExampleState();
}

class _DynamicChipExampleState extends State<DynamicChipExample> {
  final List<String> filters = ['All', 'People', 'Groups'];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: filters.map((filter) {
                final isSelected = widget.selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 5),
                  child: ChoiceChip(
                    label: Text(
                      filter,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Josefin Sans',
                        color: isSelected ? MalakColors.white : MalakColors.primary,
                      ),
                    ),
                    selected: isSelected,
                    onSelected: (bool selected) {
                      if (mounted && selected) {
                        widget.onFilterChanged(filter);
                      }
                    },
                    backgroundColor: Colors.white,
                    selectedColor: MalakColors.primary,
                    showCheckmark: false,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                      side: BorderSide(color: Colors.transparent),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        PopupMenuButton<String>(
          icon: Icon(
            Icons.local_offer,
            color: widget.selectedFilter == 'All'
                ? MalakColors.primary.withValues(alpha: 0.3)
                : widget.selectedTagFilter != 'All'
                    ? MalakColors.primary
                    : MalakColors.primary.withValues(alpha: 0.5),
          ),
          onSelected: widget.selectedFilter == 'All'
              ? null
              : (value) {
                  widget.onTagFilterChanged(value);
                },
          itemBuilder: (context) {
            if (widget.selectedFilter == 'All') {
              return [];
            }
            return [
              PopupMenuItem(
                value: 'Shared by me',
                child: Row(
                  children: [
                    Text('Shared by me'),
                    SizedBox(width: 3),
                    if (widget.selectedTagFilter == 'Shared by me')
                      Icon(Icons.check, color: MalakColors.primary, size: 18),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'Shared by others',
                child: Row(
                  children: [
                    Text('Shared by others'),
                    SizedBox(width: 3),
                    if (widget.selectedTagFilter == 'Shared by others')
                      Icon(Icons.check, color: MalakColors.primary, size: 18),
                  ],
                ),
              ),
            ];
          },
        ),
      ],
    );
  }
}

class MessageItemWidget extends StatelessWidget {
  final String name;
  final bool? isSingle;
  final String? message;
  final String time;
  final int? unreadCount;
  final bool? showUnreadCount;
  final String? profileImage;
  final bool? showStatusIcon;

  const MessageItemWidget({
    this.isSingle,
    super.key,
    required this.name,
    this.message,
    required this.time,
    this.unreadCount,
    this.showUnreadCount,
    this.profileImage,
    this.showStatusIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Container(
            height: 48.h,
            width: 48.w,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
            child: profileImage != null && profileImage!.isNotEmpty
                ? NetworkImageWidget(
                    imageUrl: "${AppUrls.imageBaseUrl}${profileImage}",
                    fit: BoxFit.cover,
                  )
                : Container(
                    height: 48.h,
                    width: 48.w,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(
                        "assets/images/dummy_user.svg",
                        height: 24.h,
                        width: 24.w,
                      ),
                    ),
                  ),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: MalakColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                4.verticalSpace,
                Text(
                  message ?? '',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: MalakColors.chatContainer,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if ((showUnreadCount ?? false) && (unreadCount ?? 0) > 0)
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: ShapeDecoration(
                      color: const Color(0xFFF20F13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(90),
                      ),
                    ),
                    child: Text(
                      unreadCount.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w700,
                        height: 0.74,
                      ),
                    ),
                  ),
                ),
              12.verticalSpace,
              Text(
                time,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: MalakColors.chatContainer,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}