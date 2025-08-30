import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:malak/core/utils/async_widget.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/showbottomsheet.dart';
import 'package:malak/core/service/local_storage_service.dart';
import 'package:malak/features/home_features/contacts/model/get_contacts.dart';
import 'package:malak/features/home_features/contacts/view/contact_page.dart';
import 'package:malak/features/home_features/contacts/view/create_newgroup.dart';

// class NewGroup extends ConsumerStatefulWidget {
//   const NewGroup({super.key});

//   @override
//   ConsumerState<NewGroup> createState() => _NewGroupState();
// }

// class _NewGroupState extends ConsumerState<NewGroup> {
//   Set<Contact> selectedContacts = {};
//   TextEditingController searchController = TextEditingController();
//   String searchQuery = "";
//   final FocusNode _focusNode = FocusNode();

//   @override
//   void dispose() {
//     searchController.dispose();
//     super.dispose();
//   }

//   // final List<Contact> contactList = [
//   //   Contact(
//   //     profileImage: 'assets/images/ic_pic.png',
//   //     showStatusIcon: true,
//   //     name: 'Athalia Putri',
//   //     phone: '+123 456 7890',
//   //     statusImage: 'assets/images/ic_status.png',
//   //   ),
//   //   Contact(
//   //     profileImage: 'assets/images/ic_frame1.png',
//   //     showStatusIcon: true,
//   //     name: 'John Doe',
//   //     phone: '+987 654 3210',
//   //     statusImage: 'assets/images/ic_frame11.png',
//   //   ),
//   //   Contact(
//   //     profileImage: 'assets/images/ic_frame1122.png',
//   //     showStatusIcon: true,
//   //     name: 'Erlan Sadewa',
//   //     phone: '+111 222 3333',
//   //     statusImage: 'assets/images/ic_status.png',
//   //   ),
//   //   Contact(
//   //     profileImage: 'assets/images/ic_frame111.png',
//   //     showStatusIcon: true,
//   //     name: 'Midala Huera',
//   //     phone: '+444 555 6666',
//   //     statusImage: 'assets/images/ic_status.png',
//   //   ),
//   //   Contact(
//   //     profileImage: 'assets/images/ic_frame1122.png',
//   //     showStatusIcon: true,
//   //     name: 'Raki Devon',
//   //     phone: '+777 888 9999',
//   //     statusImage: 'assets/images/ic_status.png',
//   //   ),
//   //   Contact(
//   //     profileImage: 'assets/images/ic_pic.png',
//   //     showStatusIcon: true,
//   //     name: 'Salsabila Akira',
//   //     phone: '+000 111 2222',
//   //     statusImage: 'assets/images/ic_status.png',
//   //   ),
//   // ];

//   @override
//   Widget build(BuildContext context) {
//     final contacts = ref.watch(localStorageServiceProvider).getSavedContacts();
//     // final filteredContacts =
//     //     contacts == null
//     //         ? []
//     //         : contacts
//     //             .where((contact) => contact.name!.toLowerCase().contains(searchQuery.toLowerCase()))
//     //             .toList();

//     return GestureDetector(
//       onTap: () {
//         FocusScope.of(context).unfocus();
//       },
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
//         child: AsyncWidget(
//           value: AsyncData(GetContacts(data: contacts)),
//           data: (data) {
//             final filteredContacts =
//                 data.data!
//                     .where(
//                       (contact) =>
//                           contact.userId != null &&
//                           contact.name!.toLowerCase().contains(searchQuery.toLowerCase()),
//                     )
//                     .toList();
//             return Column(
//               children: [
//                 Row(
//                   children: [
//                     Align(
//                       alignment: Alignment.topRight,
//                       child: InkWell(
//                         onTap: () {
//                           Navigator.of(context).pop();
//                         },
//                         child: Image.asset(
//                           'assets/images/ic_back_arrow.png',
//                           height: 24,
//                           width: 24,
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       child: Align(
//                         alignment: Alignment.topCenter,
//                         child: Text(
//                           'New Group',
//                           style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.w700,
//                             color: MalakColors.primary,
//                           ),
//                         ),
//                       ),
//                     ),
//                     Align(
//                       alignment: Alignment.topRight,
//                       child: InkWell(
//                         onTap: () {
//                           ShowBottomDynamicSheet().showDynamicBottomSheet(
//                             context,
//                             CreateNewgroup(selectedContacts: selectedContacts.toList()),
//                           );
//                         },
//                         child: Text(
//                           'Next',
//                           style: TextStyle(
//                             fontSize: 14.sp,
//                             fontWeight: FontWeight.w600,
//                             color: MalakColors.primary,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),

//                 16.verticalSpace,
//                 // Search bar
//                 TextFormField(
//                   onTapOutside: (event) {
//                     _focusNode.unfocus();
//                   },
//                   textInputAction: TextInputAction.done,
//                   controller: searchController,
//                   cursorColor: MalakColors.primary,
//                   style: TextStyle(fontSize: 16, color: MalakColors.primary),
//                   decoration: InputDecoration(
//                     filled: true,
//                     fillColor: MalakColors.filledColor,
//                     hintText: 'Search',
//                     hintStyle: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: Color(0xFFAAC4CC),
//                     ),
//                     prefixIcon: Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Image.asset(
//                         'assets/images/ic_search_icon.png',
//                         height: 16,
//                         width: 16,
//                         color: const Color(0xFFAAC4CC),
//                       ),
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       borderSide: BorderSide.none,
//                     ),
//                   ),
//                   onChanged: (value) {
//                     setState(() {
//                       searchQuery = value;
//                     });
//                   },
//                 ),

//                 if (selectedContacts.isNotEmpty)
//                   SizedBox(
//                     height: 70,
//                     child: ListView.separated(
//                       scrollDirection: Axis.horizontal,
//                       itemCount: selectedContacts.length,
//                       itemBuilder: (context, index) {
//                         final contact = selectedContacts.elementAt(index);
//                         return RawChip(
//                           shape: RoundedRectangleBorder(
//                             side: BorderSide(color: MalakColors.primary, width: 1.5),
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           label: Text(contact.name!, style: TextStyle(color: MalakColors.primary)),
//                           deleteIcon: Image.asset(
//                             'assets/images/ic_cross.png',
//                             color: MalakColors.primary,
//                             height: 8.h,
//                             width: 8.w,
//                           ),
//                           onDeleted: () {
//                             setState(() {
//                               selectedContacts.remove(contact);
//                             });
//                           },
//                           backgroundColor: Colors.white,
//                         );
//                       },
//                       separatorBuilder: (_, __) => const SizedBox(width: 12),
//                     ),
//                   ),
//                 10.verticalSpace,
//                 const Divider(color: Color(0xFFE2E2E2), thickness: 1),

//                 // Contact List
//                 ListView.separated(
//                   physics: const NeverScrollableScrollPhysics(),
//                   shrinkWrap: true,
//                   itemCount: filteredContacts.length,
//                   itemBuilder: (context, index) {
//                     final contact = filteredContacts[index];
//                     final isSelected = selectedContacts.contains(contact);

//                     return Contact(
//                       userId: contact.userId,
//                       name: contact.name,
//                       profileImage: contact.profilePicture,
//                       // : 'https://picsum.photos/seed/${contact.phone ?? contact.email ?? contact.name ?? UniqueKey()}/200/200',
//                       phone: contact.phone,
//                       // showStatusIcon: contact.showStatusIcon,
//                       showCheckbox: true,
//                       // statusImage: contact.statusImage,
//                       isSelected: isSelected,
//                       // fillColor:
//                       //     (isSelected)
//                       //         ? WidgetStateProperty.all(MalakColors.primary)
//                       //         : WidgetStateProperty.all(Colors.transparent),
//                       onChanged: (value) {
//                         setState(() {
//                           final exists = selectedContacts.any(
//                             (c) => c.name == contact.name && c.phone == contact.phone,
//                           );
//                           if (exists) {
//                             selectedContacts.removeWhere(
//                               (c) => c.name == contact.name && c.phone == contact.phone,
//                             );
//                           } else {
//                             selectedContacts.add(
//                               Contact(
//                                 isSelected: isSelected,
//                                 userId: contact.userId,
//                                 fillColor: WidgetStateProperty.all(MalakColors.primary),
//                                 name: contact.name,
//                                 phone: contact.phone,
//                                 profileImage: contact.profilePicture,
//                               ),
//                             );
//                           }
//                         });
//                       },
//                     );
//                   },
//                   separatorBuilder:
//                       (_, __) => const Divider(color: Color(0xFFE2E2E2), thickness: 1),
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
class NewGroup extends ConsumerStatefulWidget {
  const NewGroup({super.key});

  @override
  ConsumerState<NewGroup> createState() => _NewGroupState();
}

class _NewGroupState extends ConsumerState<NewGroup> {
  Set<int> selectedContactIds = {};
  TextEditingController searchController = TextEditingController();
  String searchQuery = "";
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final contacts = ref.watch(localStorageServiceProvider).getSavedContacts();
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: AsyncWidget(
          value: AsyncData(GetContacts(data: contacts)),
          data: (data) {
            final filteredContacts =
                data.data!
                    .where(
                      (datum) =>
                          datum.userId != null &&
                          datum.name!.toLowerCase().contains(searchQuery.toLowerCase()),
                    )
                    .map(
                      (datum) => Contact(
                        countryCode: datum.countryCode,
                        userId: datum.userId,
                        name: datum.name,
                        phone: datum.phone,
                        profileImage: datum.profilePicture,
                      ),
                    )
                    .toList();
            final selectedContactsList =
                filteredContacts.where((c) => selectedContactIds.contains(c.userId)).toList();

            return Column(
              children: [
                Row(
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Image.asset(
                          'assets/images/ic_back_arrow.png',
                          height: 24,
                          width: 24,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Text(
                          'New Group',
                          style: TextStyle(
                            fontSize: 24,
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
                          if (selectedContactIds.isEmpty) {
                            Fluttertoast.showToast(
                              msg: "Please select at least one contact to proceed.",
                              backgroundColor: Colors.red,
                              textColor: Colors.white,
                              toastLength: Toast.LENGTH_LONG,
                            );
                            // ScaffoldMessenger.of(context).showSnackBar(
                            //   SnackBar(
                            //     content: Text("Please select at least one contact to proceed."),
                            //     backgroundColor: Colors.redAccent,
                            //   ),
                            // );
                            return;
                          }

                          ShowBottomDynamicSheet().showDynamicBottomSheet(
                            context,
                            CreateNewgroup(selectedContacts: selectedContactsList),
                          );

                          // ShowBottomDynamicSheet().showDynamicBottomSheet(
                          //   context,
                          //   CreateNewgroup(selectedContacts: selectedContactsList),
                          // );
                        },
                        child: Text(
                          'Next',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: MalakColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                16.verticalSpace,

                TextFormField(
                  onTapOutside: (event) {
                    _focusNode.unfocus();
                  },
                  textInputAction: TextInputAction.done,
                  controller: searchController,
                  cursorColor: MalakColors.primary,
                  style: TextStyle(fontSize: 16, color: MalakColors.primary),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: MalakColors.filledColor,
                    hintText: 'Search',
                    hintStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFAAC4CC),
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset(
                        'assets/images/ic_search_icon.png',
                        height: 16,
                        width: 16,
                        color: const Color(0xFFAAC4CC),
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),

                if (selectedContactsList.isNotEmpty)
                  SizedBox(
                    height: 70,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: selectedContactsList.length,
                      itemBuilder: (context, index) {
                        final contact = selectedContactsList[index];
                        return RawChip(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: MalakColors.primary, width: 1.5),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          label: Text(contact.name!, style: TextStyle(color: MalakColors.primary)),
                          deleteIcon: Image.asset(
                            'assets/images/ic_cross.png',
                            color: MalakColors.primary,
                            height: 8.h,
                            width: 8.w,
                          ),
                          onDeleted: () {
                            setState(() {
                              selectedContactIds.remove(contact.userId);
                            });
                          },
                          backgroundColor: Colors.white,
                        );
                      },
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                    ),
                  ),

                10.verticalSpace,
                const Divider(color: Color(0xFFE2E2E2), thickness: 1),

                ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: filteredContacts.length,
                  itemBuilder: (context, index) {
                    final contact = filteredContacts[index];
                    final isSelected = selectedContactIds.contains(contact.userId);
                    return Contact(
                      countryCode: contact.countryCode,
                      userId: contact.userId,
                      name: contact.name,
                      profileImage: contact.profileImage,
                      phone: contact.phone,
                      showCheckbox: true,
                      isSelected: isSelected,
                      onChanged: (value) {
                        setState(() {
                          if (isSelected) {
                            selectedContactIds.remove(contact.userId);
                          } else {
                            selectedContactIds.add(contact.userId!);
                          }
                        });
                      },
                    );
                  },
                  separatorBuilder:
                      (_, __) => const Divider(color: Color(0xFFE2E2E2), thickness: 1),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
