import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutterutils/chatpage/controller/chat_provider.dart';
import 'package:flutterutils/singlechat/view/singlechat.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final currentUser = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    // Delay to ensure widget is built before requesting focus
    _searchController.addListener(() {
      context.read<ChatProvider>().setSearchQuery(_searchController.text);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final chatprovider = context.watch<ChatProvider>();

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(left: 10.w, top: 60.h),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(8.w),
              child: GestureDetector(
                // onTap: () => FocusScope.of(context).unfocus(),
                child: TextField(
                  focusNode: _focusNode,
                  controller: _searchController,
                  autofocus: false,
                  decoration: InputDecoration(
                    hintText: "Search...",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(55.r),
                    ),
                  ),
                ),
              ),
            ),

            Expanded(
              child:
                  chatprovider.chatList.isEmpty
                      ? const Center(child: CircularProgressIndicator())
                      : ListView.builder(
                        itemCount: chatprovider.filteredChats.length,
                        itemBuilder: (context, index) {
                          final chat = chatprovider.filteredChats[index];
                          final formattedTime =
                              chat["lastMessageTime"] != null
                                  ? DateFormat('hh:mm a').format(
                                    (chat["lastMessageTime"] as Timestamp)
                                        .toDate(),
                                  )
                                  : "";

                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: const Color.fromARGB(
                                255,
                                182,
                                237,
                                234,
                              ),
                              radius: 30.r,
                              child: Text(
                                chat["name"][0].toString().toUpperCase(),
                                style: TextStyle(fontSize: 25.sp),
                              ),
                            ),
                            title: Text(chat["name"]),
                            subtitle: Text(
                              chat["lastMessage"].isNotEmpty
                                  ? chat["lastMessage"]
                                  : "No messages yet",
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: Text(formattedTime),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => Singlechat(
                                        receiverId: chat["userId"],
                                        firstletter: chat["name"][0],
                                        name: chat["name"],
                                      ),
                                ),
                              );
                            },
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
