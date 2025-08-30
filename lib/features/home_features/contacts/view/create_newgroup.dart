import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:malak/core/utils/appbutton.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/image_picker.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/validator.dart';
import 'package:malak/features/home_features/contacts/model/create_group_notifier.dart';
import 'package:malak/features/home_features/contacts/notifier/provider/create_group_provider.dart';
import 'package:malak/features/home_features/contacts/state/create_group.dart';
import 'package:malak/features/home_features/home_pages/view/add_request.dart';

import 'package:malak/features/home_features/contacts/view/contact_page.dart';

class CreateNewgroup extends ConsumerStatefulWidget {
  final List<Contact> selectedContacts;
  const CreateNewgroup({super.key, required this.selectedContacts});

  @override
  ConsumerState<CreateNewgroup> createState() => _CreateNewgroupState();
}

class _CreateNewgroupState extends ConsumerState<CreateNewgroup> {
  final FocusNode _focusNode = FocusNode();
  final _formsKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(createGroupProvider.notifier);
      final userIds =
          widget.selectedContacts
              .where((contact) => contact.userId != null)
              .map((contact) => contact.userId!)
              .toList();
      print('All selected user IDs: $userIds');
      notifier.updateIds(userIds);
      ref.listenManual(createGroupNotifierProvider, (previous, next) {
        switch (next) {
          case AsyncData<CreateGroupState?> data when data.value != null:
            final groupData = data.value;
            if (groupData?.groupEvent == CreateGroupStateEvent.createGroup) {
              String? groupUniqueId;
              String? message;
              if (groupData?.response != null) {
                try {
                  final responseJson = jsonDecode(groupData!.response!);
                  groupUniqueId = responseJson['group']?['id']?.toString();
                  ;
                  message = responseJson['message'] ?? 'Group created successfully';
                  print('Extracted unique_id: $groupUniqueId');
                } catch (e) {
                  print('Error parsing response: $e');
                }
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message ?? ''),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 1),
                ),
              );

              if (groupUniqueId != null) {
                context.navigateTo(AddRequest(isFromGroupChat: true, groupId: groupUniqueId));
              }
              // context.navigateTo(AddRequest(isFromGroupChat: true, groupId: homeData?.response?.id));

              break;
            }
          case AsyncError error:
            Fluttertoast.showToast(
              msg: error.error.toString(),
              backgroundColor: Colors.red,
              textColor: Colors.white,
              toastLength: Toast.LENGTH_LONG,
            );
            break;
        }
        ;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(createGroupProvider.notifier);
    final validate = ref.watch(validatorsProvider);
    return SingleChildScrollView(
      child: Form(
        key: _formsKey,
        child: Column(
          children: [
            23.verticalSpace,
            Row(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                    onTap: () {
                      context.pop();
                    },
                    child: Padding(
                      padding: EdgeInsets.only(left: 14),
                      child: Image.asset(
                        'assets/images/ic_back_arrow.png',
                        height: 24.h,
                        width: 24.w,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Text(
                      textAlign: TextAlign.center,
                      'Create Group',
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
                    child: Padding(
                      padding: EdgeInsets.only(right: 14),
                      child: Image.asset(
                        'assets/images/ic_cross.png',
                        height: 14.h,
                        width: 14.w,
                        color: MalakColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            24.verticalSpace,
            Row(
              children: [
                34.horizontalSpace,
                ImagePickerForm(
                  context: context,
                  onSaved: (val) {
                    if (val != null) {
                      notifier.updateProfilePicture(val.path);
                    }
                  },
                ),
              ],
            ),
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 24),
            //   child: Row(
            //     children: [
            //       InkWell(
            //         onTap: _pickImage,
            //         child:
            //             _image == null
            //                 ? Image.asset(
            //                   'assets/images/ic_image_picker.png',
            //                   height: 70.h,
            //                   width: 70.w,
            //                 )
            //                 : CircleAvatar(radius: 40, backgroundImage: FileImage(_image!)),
            //       ),
            //       16.horizontalSpace,
            //       InkWell(
            //         onTap: _pickImage,
            //         child: Text(
            //           'Add Profile Picture',
            //           style: TextStyle(
            //             fontSize: 14.sp,
            //             fontWeight: FontWeight.w700,
            //             color: MalakColors.textSecondary,
            //             height: 1.70,
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            11.verticalSpace,
            Padding(
              padding: EdgeInsets.only(right: 24, left: 24),
              child: TextFormField(
                onTapOutside: (event) {
                  _focusNode.unfocus();
                },
                textInputAction: TextInputAction.done,
                validator: (val) => validate.validateName(val),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                cursorColor: Colors.black,
                style: TextStyle(fontSize: 20.sp, color: MalakColors.primary),
                decoration: InputDecoration(
                  hintText: 'Group name',
                  hintStyle: TextStyle(
                    color: MalakColors.textOnPrimary,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w400,
                  ),

                  fillColor: MalakColors.filledColor,
                ),
                onChanged: (value) {
                  notifier.updateGroupName(value);
                },
              ),
            ),
            24.verticalSpace,
            Container(
              height: MediaQuery.sizeOf(context).height / 2.3,
              width: double.infinity,
              child: Column(
                children: [
                  Divider(color: Color(0xFFE2E2E2), thickness: 1, height: 1),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children:
                            widget.selectedContacts
                                .map(
                                  (contact) => Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 24),
                                        child: Contact(
                                          countryCode: contact.countryCode,
                                          userId: contact.userId,
                                          profileImage: contact.profileImage,
                                          showStatusIcon: true,
                                          showCheckbox: false,
                                          name: contact.name,
                                          phone: contact.phone,
                                          // statusImage: 'assets/images/ic_status.png',
                                        ),
                                      ),
                                      const Divider(color: Color(0xFFE2E2E2), thickness: 1),
                                    ],
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 24),
            //   child: Contact(
            //     profileImage: 'assets/images/ic_frame11.png',
            //     showStatusIcon: true,
            //     showCheckbox: false,
            //     name: 'Athalia Putri',
            //     phone: '+123 456 7890',
            //     statusImage: 'assets/images/ic_status.png',
            //   ),
            // ),
            // Divider(color: Color(0xFFE2E2E2), thickness: 1, height: 1),
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 24),
            //   child: Contact(
            //     profileImage: 'assets/images/ic_frame1122.png',
            //     showStatusIcon: true,
            //     showCheckbox: false,
            //     name: 'Athalia Putri',
            //     phone: '+123 456 7890',
            //     statusImage: 'assets/images/ic_status.png',
            //   ),
            // ),
            24.verticalSpace,
            Padding(
              padding: EdgeInsets.only(right: 24, left: 24),
              child: PrimaryButton(
                isLoading: ref.watch(createGroupNotifierProvider) is AsyncLoading,
                title: 'Create Group',
                onClick: () {
                  if (_formsKey.currentState!.validate()) {
                    _formsKey.currentState?.save();
                    ref.read(createGroupNotifierProvider.notifier).createGroup();
                  } else {
                    Fluttertoast.showToast(
                      msg: 'Please fill required fields',
                      backgroundColor: Colors.red,
                      textColor: Colors.white,
                    );
                  }

                  // context.navigateTo(AddRequest(isFromGroupChat: true));
                },
              ),
            ),
            60.verticalSpace,
          ],
        ),
      ),
    );
  }
}
