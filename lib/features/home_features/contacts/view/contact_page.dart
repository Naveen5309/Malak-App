import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:malak/core/utils/appbutton.dart';
import 'package:malak/core/utils/async_widget.dart';
import 'package:malak/core/utils/baseUrl.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/network_image.dart';
import 'package:malak/core/utils/showbottomsheet.dart';
import 'package:malak/core/service/local_storage_service.dart';
import 'package:malak/features/home_features/contacts/notifier/contact_notifier.dart';
import 'package:malak/features/home_features/contacts/notifier/provider/contact_notifier.dart';
import 'package:malak/features/home_features/contacts/view/new_group.dart';
import 'package:malak/features/home_features/home_pages/view/add_request.dart';
import 'package:malak/features/home_features/home_pages/view/home_page.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactPage extends ConsumerStatefulWidget {
  const ContactPage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ContactPageState();
}

class _ContactPageState extends ConsumerState<ContactPage> {
  Set<String> selectedContactNames = {};
  bool _isGrantingPermission = false;
  TextEditingController searchController = TextEditingController();
  String searchQuery = "";
  final showLoaderProvider = StateProvider<bool>((ref) => true);

  final ScrollController _scrollController = ScrollController();
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) {
        ref.read(showLoaderProvider.notifier).state = false;
      }
    });
  }

  final FocusNode _focusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    final hasImportedContacts = ref.watch(hasImportedContactsProvider);
    final contacts = ref.watch(contactsNotifierProvider);
    final conatctPermisssion = ref.watch(getPhoneContactProvider);
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Align(
            alignment: Alignment.topLeft,
            child: Text(
              "Contact",
              style: TextStyle(
                color: MalakColors.primary,
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 24),
              child: InkWell(
                onTap: () {
                  ShowBottomDynamicSheet().showDynamicBottomSheet(
                    context,
                    NewGroup(),
                  );
                },
                child: Row(
                  children: [
                    Image.asset(
                      'assets/images/ic_add.png',
                      color: MalakColors.textSecondary,
                      height: 10.h,
                      width: 10.w,
                    ),
                    Text(
                      " New Group",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: MalakColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        body:
            _isGrantingPermission ||
                    (homeNotifierProvider).notifier is AsyncLoading
                ? Center(child: LoadingWidget())
                : conatctPermisssion is ContactsPermissionDenied
                ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Please grant permission to access contacts."),
                      SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: ElevatedButton(
                          onPressed: () async {
                            final status = await Permission.contacts.request();
                            if (status.isGranted) {
                              try {
                                final status =
                                    await Permission.contacts.request();
                                if (status.isGranted) {
                                  setState(() {
                                    _isGrantingPermission = true;
                                  });
                                  await ref
                                      .read(homeNotifierProvider.notifier)
                                      .fetchContact();
                                  ref.watch(contactsNotifierProvider);
                                  await Future.delayed(Duration(seconds: 2));
                                } else if (status.isPermanentlyDenied) {
                                  await openAppSettings();
                                }
                              } finally {
                                if (mounted) {
                                  setState(() {
                                    _isGrantingPermission = false;
                                  });
                                }
                              }
                            }
                          },
                          child: Text("Grant Permission"),
                        ),
                      ),
                    ],
                  ),
                )
                : ref.watch(homeNotifierProvider).isLoading
                ? Center(child: LoadingWidget())
                : contacts.isEmpty && !hasImportedContacts
                ? Center(
                  child:
                      ref.watch(homeNotifierProvider).isLoading
                          ? LoadingWidget()
                          : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("No contacts found"),
                              SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 16,
                                ),
                                child: PrimaryButton(
                                  isLoading:
                                      (homeNotifierProvider.notifier)
                                          is AsyncLoading,
                                  onClick: () {
                                    ref
                                        .read(homeNotifierProvider.notifier)
                                        .fetchContact();
                                  },
                                  title: "Retry",
                                ),
                              ),
                            ],
                          ),
                )
                // conatctPermisssion is ContactsPermissionDenied
                //     ? Center(
                //       child: Column(
                //         mainAxisAlignment: MainAxisAlignment.center,
                //         children: [
                //           Text("Please grant permission to access contacts."),
                //           SizedBox(height: 16),
                //           Padding(
                //             padding: const EdgeInsets.symmetric(horizontal: 25),
                //             child: ElevatedButton(
                //               onPressed: () async {
                //                 final status = await Permission.contacts.request();
                //                 if (status.isGranted) {
                //                   ref.read(homeNotifierProvider.notifier).fetchContact();
                //                 } else if (status.isPermanentlyDenied) {
                //                   await openAppSettings();
                //                 }
                //               },
                //               child: Text("Grant Permission"),
                //             ),
                //           ),
                //         ],
                //       ),
                //     )
                : RefreshIndicator(
                  color: MalakColors.primary,
                  onRefresh: () async {
                    ref.invalidate(localStorageServiceProvider);
                  },
                  child: CustomScrollView(
                    controller: _scrollController,
                    slivers: [
                      SliverAppBar(
                        automaticallyImplyLeading: false,
                        titleSpacing: 0,
                        toolbarHeight: 100,
                        floating: true,
                        snap: true,
                        title: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: TextFormField(
                            onTapOutside: (event) {
                              _focusNode.unfocus();
                            },
                            textInputAction: TextInputAction.done,
                            controller: searchController,
                            cursorColor: MalakColors.primary,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: MalakColors.primary,
                            ),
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
                                child: Image.asset(
                                  'assets/images/ic_search_icon.png',
                                  height: 8,
                                  width: 8,
                                ),
                              ),
                            ),
                            onChanged: (value) {
                              ref
                                  .read(contactsNotifierProvider.notifier)
                                  .searchContacts(value);
                            },
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child:
                            contacts.isEmpty
                                ? Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical:
                                            MediaQuery.sizeOf(context).height /
                                            3.5,
                                      ),
                                      child: Center(
                                        child: Text("No contacts found"),
                                      ),
                                    ),
                                  ],
                                )
                                : ListView.separated(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  // itemCount: isLoading ? 8 : filteredContacts.length,
                                  itemCount: contacts.length,
                                  separatorBuilder:
                                      (_, __) => Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 24,
                                        ),
                                        child: Divider(
                                          color: Color(0xFFE2E2E2),
                                          thickness: 1,
                                        ),
                                      ),
                                  itemBuilder: (context, index) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                      ),
                                      child: InkWell(
                                        onTap: () {
                                          if (contacts[index].needInvite != 0) {
                                            context.navigateTo(
                                              AddRequest(
                                                isFromContactPage: true,
                                                userId: contacts[index].userId,
                                              ),
                                            );
                                          }
                                        },
                                        child: Contact(
                                          countryCode:
                                              contacts[index].countryCode,
                                          name: contacts[index].name,
                                          profileImage:
                                              contacts[index].profilePicture,
                                          phone: contacts[index].phone ?? '',
                                          showCheckbox: false,
                                          invite:
                                              contacts[index].needInvite == 0
                                                  ? 'Invite'
                                                  : '',
                                        ),
                                      ),
                                    );
                                  },
                                ),
                      ),
                    ],
                  ),
                ),
      ),
    );
  }
}

class Contact extends StatelessWidget {
  final String? profileImage;
  final bool? showStatusIcon;
  final bool? showCheckbox;
  final bool? isSelected;
  final int? userId;
  final String? invite;
  final String? block;
  final WidgetStateProperty<Color?>? fillColor;
  final ValueChanged<bool?>? onChanged;
  final String? name;
  final String? phone;
  final String? countryCode;
  final String? statusImage;
  const Contact({
    super.key,
    this.userId,
    this.profileImage,
    this.fillColor,
    this.invite,
    this.block,
    this.showStatusIcon,
    this.showCheckbox,
    this.isSelected,
    this.onChanged,
    this.name,
    this.phone,
    this.countryCode,
    this.statusImage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.h,
            decoration: const BoxDecoration(shape: BoxShape.circle),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(2.0),
                  child:
                      (profileImage != null)
                          ? NetworkImageWidget(
                            cacheImages: true,
                            imageUrl: "${AppUrls.imageBaseUrl}${profileImage}",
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
                // if (showStatusIcon!)
                //   Positioned(
                //    bottom: 5,
                //    right: 5,
                //     child: Image.asset('assets/images/ic_status.png', height: 12.h, width: 12.w),
                //   ),
              ],
            ),
          ),
          16.horizontalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.55,
                child: Text(
                  name!,
                  style: TextStyle(
                    fontSize: 16.sp,
                    overflow: TextOverflow.ellipsis,
                    fontWeight: FontWeight.w700,
                    color: MalakColors.primary,
                  ),
                ),
              ),
              Row(
                children: [
                  Text(
                    countryCode!,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: MalakColors.chatContainer,
                    ),
                  ),
                  SizedBox(width: 5),
                  Text(
                    phone!,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: MalakColors.chatContainer,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Spacer(),
          Text(
            invite ?? '',
            style: TextStyle(fontSize: 14.sp, color: MalakColors.textSecondary),
          ),
          Text(
            block ?? '',
            style: TextStyle(fontSize: 14.sp, color: MalakColors.textSecondary),
          ),
          if (showCheckbox!)
            GestureDetector(
              onTap:
                  onChanged != null
                      ? () => onChanged!(!(isSelected ?? false))
                      : null,
              child: SizedBox(
                width: 24.w,
                height: 24.h,
                child:
                    (isSelected ?? false)
                        ? SvgPicture.asset("assets/images/checkbox_true.svg")
                        : SvgPicture.asset("assets/images/checkbox_false.svg"),
              ),
            ),
          // SizedBox(
          //   width: 24.w,
          //   height: 24.h,
          //   child:
          //       (isSelected ?? false)
          //           ? SvgPicture.asset("assets/images/checkbox_true.svg")
          //           : SvgPicture.asset("assets/images/checkbox_false.svg"),
          //   // Checkbox(
          //   //   key: UniqueKey(),
          //   //   value: isSelected ?? false,
          //   //   onChanged: onChanged,
          //   //   // fillColor: fillColor,
          //   //   checkColor: Colors.blue,
          //   //   activeColor: Colors.red,
          //   //   side: BorderSide(color: Colors.grey.shade300, width: 2),
          //   //   shape: const CircleBorder(),
          //   // ),
          // ),
        ],
      ),
    );
  }
}
