import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/showbottomsheet.dart';
import 'package:malak/features/home_features/contacts/notifier/contact_notifier.dart';
import 'package:malak/features/home_features/home_pages/view/add_request.dart';
import 'package:malak/features/home_features/contacts/view/contact_page.dart';
import 'package:malak/features/home_features/home_pages/view/home_page.dart';
import 'package:malak/features/home_features/contacts/view/new_group.dart';
import 'package:malak/features/home_features/contacts/notifier/provider/contact_notifier.dart';
import 'package:malak/core/service/local_storage_service.dart';
import 'package:permission_handler/permission_handler.dart';

class NewChat extends ConsumerStatefulWidget {
  const NewChat({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _NewChatState();
}

class _NewChatState extends ConsumerState<NewChat> {
  final FocusNode _focusNode = FocusNode();

  Set<String> selectedContactNames = {};
  TextEditingController searchController = TextEditingController();
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final contacts = ref.watch(contactsNotifierProvider);
    final conatctPermisssion = ref.watch(getPhoneContactProvider);
    return conatctPermisssion is ContactsPermissionDenied
        ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Please grant permission to access contacts."),
              SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child:
                 ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MalakColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                  ),
                  onPressed: () async {
                    final status = await Permission.contacts.request();
                    if (status.isGranted) {
                      ref.read(homeNotifierProvider.notifier).fetchContact();
                    } else if (status.isPermanentlyDenied) {
                      await openAppSettings();
                    }
                  },
                  child: Text("Grant Permission"),
                ),
              ),
            ],
          ),
        )
        : RefreshIndicator(
          color: MalakColors.primary,
          onRefresh: () async {
            ref.invalidate(localStorageServiceProvider);
          },
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 24),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Text(
                          textAlign: TextAlign.center,
                          'New Chat',
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w700,
                            color: MalakColors.primary,
                          ),
                        ),
                      ),
                    ),

                    Align(
                      alignment: Alignment.topRight,
                      child: InkWell(
                        onTap: () {
                          context.pop();
                        },
                        child: Image.asset('assets/images/ic_cross.png', height: 14.h, width: 14.w),
                      ),
                    ),
                  ],
                ),
                16.verticalSpace,
                TextFormField(
                  textInputAction: TextInputAction.done,
                  focusNode: _focusNode,
                  onTapOutside: (event) {
                    _focusNode.unfocus();
                  },
                  controller: searchController,
                  cursorColor: MalakColors.primary,
                  style: TextStyle(fontSize: 16.sp, color: MalakColors.primary),
                  decoration: InputDecoration(
                    fillColor: MalakColors.filledColor,
                    hintText: 'Search',
                    hintStyle: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFAAC4CC),
                    ),
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Image.asset('assets/images/ic_search_icon.png', height: 8, width: 8),
                    ),
                  ),
                  onChanged: (value) {
                    ref.read(contactsNotifierProvider.notifier).searchContacts(value);
                  },
                ),
                16.verticalSpace,
                Divider(color: Color(0xFFE2E2E2), thickness: 1, height: 1),
                20.verticalSpace,
                InkWell(
                  onTap: () {
                    ShowBottomDynamicSheet().showDynamicBottomSheet(context, NewGroup());
                  },
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/ic_add.png',
                        color: MalakColors.textSecondary,
                        height: 10.h,
                        width: 10.w,
                      ),
                      8.horizontalSpace,
                      Text(
                        'New Group',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: MalakColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                // 16.verticalSpace,
                // InkWell(
                //   // onTap: () {
                //   //   ShowBottomDynamicSheet().showDynamicBottomSheet(context, AddContactScreen());
                //   // },
                //   child: Row(
                //     children: [
                //       Image.asset(
                //         'assets/images/ic_add.png',
                //         color: MalakColors.textSecondary,
                //         height: 10.h,
                //         width: 10.w,
                //       ),
                //       8.horizontalSpace,
                //       Text(
                //         'New Contact',
                //         style: TextStyle(
                //           fontSize: 16.sp,
                //           fontWeight: FontWeight.w700,
                //           color: MalakColors.textSecondary,
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                16.verticalSpace,
                Divider(color: Color(0xFFE2E2E2), thickness: 1, height: 1),
                16.verticalSpace,
                ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: contacts.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: InkWell(
                        onTap: () {
                          if (contacts[index].needInvite != 0) {
                            context.navigateTo(
                              AddRequest(isFromContactPage: true, userId: contacts[index].userId),
                            );
                          }
                        },
                        child: Contact(
                          countryCode: contacts[index].countryCode,
                          name: contacts[index].name ?? '',
                          profileImage: contacts[index].profilePicture,
                          phone: contacts[index].phone ?? '',
                          showCheckbox: false,
                          invite: contacts[index].needInvite == 0 ? 'Invite' : '',
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return const Divider(color: Color(0xFFE2E2E2), thickness: 1, height: 1);
                  },
                ),
              ],
            ),
          ),
        );
  }
}
