import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/features/home_features/contacts/view/contact_page.dart';
import 'package:malak/features/home_features/home_pages/view/add_request.dart';
import 'package:malak/features/home_features/home_pages/view/home_page.dart';
import 'package:malak/features/home_features/messages/notifier/provider/pagination_all_single_chats.dart';
import 'package:malak/features/home_features/messages/notifier/provider/pagination_groups.dart';
import 'package:malak/features/home_features/messages/view/chat_page.dart';
import 'package:malak/features/home_features/profile/view/profile_page.dart';

class BottomBar extends ConsumerStatefulWidget {
  final int? initialIndex;
  const BottomBar({super.key, this.initialIndex});
  @override
  ConsumerState<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends ConsumerState<BottomBar> {
  @override
  void initState() {
    super.initState();
    if (widget.initialIndex != null) {
      Future.microtask(() => ref.read(selectedIndexProvider.notifier).state = widget.initialIndex!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(selectedIndexProvider);
    void _onItemTapped(int index) {
       if (index == 2) {
        ref.invalidate(getAllGroupsNotifierProvider);
        ref.invalidate(getAllSingleChatsNotifierProvider);
    // ref.invalidate(getGroupChatsProvider);
    // ref.invalidate(getSingleChatMessageProvider);
  }
      // ref.read(selectedIndexProvider.notifier). = index;
      ref.read(selectedIndexProvider.notifier).update((_) => index);
    }

    Widget _buildNavItem({
      required String label,
      required int index,
      required String unSelectedAsset,
      required String selectedAsset,
    }) {
      bool isSelected = selectedIndex == index;
      return Expanded(
        child: GestureDetector(
          onTap: () => _onItemTapped(index),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(isSelected ? selectedAsset : unSelectedAsset, width: 26.w, height: 26.h),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.normal,
                  color: isSelected ? MalakColors.primary : const Color(0xFF577680),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: false,
      body: IndexedStack(
        index: selectedIndex,
        children: const [HomePage(), ContactPage(), ChatPage(), ProfilePage()],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: SizedBox(
        height: 64.h,
        width: 64.w,
        child: FloatingActionButton(
          onPressed: () => context.navigateTo(AddRequest()),
          backgroundColor: const Color(0xFF164C63),
          shape: const CircleBorder(),
          child: Icon(Icons.add, size: 32.sp, color: Colors.white),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: MalakColors.primary.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: SizedBox(
            height: 130,
            child: BottomAppBar(
              shape: const CircularNotchedRectangle(),
              notchMargin: 10,
              color: Colors.white,
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildNavItem(
                      label: 'Home',
                      index: 0,
                      unSelectedAsset: 'assets/images/ic_home.png',
                      selectedAsset: 'assets/images/ic_home_2.png',
                    ),
                    _buildNavItem(
                      label: 'Contacts',
                      index: 1,
                      unSelectedAsset: 'assets/images/ic_contact.png',
                      selectedAsset: 'assets/images/ic_contact_2.png',
                    ),
                    30.horizontalSpace,
                    _buildNavItem(
                      
                      label: 'Messages',
                      index: 2,
                      unSelectedAsset: 'assets/images/ic_messages.png',
                      selectedAsset: 'assets/images/ic_messages_2.png',
                    ),
                    _buildNavItem(
                      label: 'Profile',
                      index: 3,
                      unSelectedAsset: 'assets/images/ic_profile.png',
                      selectedAsset: 'assets/images/ic_profile_2.png',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final selectedIndexProvider = StateProvider<int>((ref) => 0);
