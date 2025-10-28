import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutterutils/chatpage/controller/chat_provider.dart';
import 'package:flutterutils/singlechat/view/singlechat.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});
  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final currentUser = FirebaseAuth.instance.currentUser;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    final chatProvider = context.read<ChatProvider>();
    chatProvider.fetchChats();

    _searchController.addListener(() {
      context.read<ChatProvider>().setSearchQuery(_searchController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    final chatprovider = context.watch<ChatProvider>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "Messages",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24.sp),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(8.w),
              child: TextField(
                focusNode: _searchFocus,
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

            Padding(
              padding: EdgeInsets.only(left: 15.w, top: 10.h),
              child: Text(
                "Chat",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
              ),
            ),

            Expanded(
              child:
                  chatprovider.chatList.isEmpty
                      ? Center(child: CircularProgressIndicator())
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
