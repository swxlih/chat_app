import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutterutils/chatpage/controller/chat_provider.dart';
import 'package:flutterutils/singlechat/controller/singlechat_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class Singlechat extends StatefulWidget {
  final String name;
  final String firstletter;
  final String receiverId;

  const Singlechat({
    super.key,
    required this.name,
    required this.firstletter,
    required this.receiverId,
  });

  @override
  State<Singlechat> createState() => _SinglechatState();
}

class _SinglechatState extends State<Singlechat> {
  final TextEditingController _messageController = TextEditingController();
  

  @override
  Widget build(BuildContext context) {
    
    return ChangeNotifierProvider(
      create: (_) => SinglechatProvider(receiverId: widget.receiverId),
      child: Consumer<SinglechatProvider>(
        builder: (context, provider, _) {
          return Scaffold(
        backgroundColor: Color.fromARGB(255, 234, 233, 233),
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 234, 233, 233),
          toolbarHeight: 110.h,
          elevation: 0,
          leading: Padding(
            padding: EdgeInsets.only(left: 8.w, top: 8.h, bottom: 8.h),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back),
              ),
            ),
          ),
          title: Row(
            children: [
              CircleAvatar(radius: 28.r, child: Text(widget.firstletter)),
              Padding(
                padding: EdgeInsets.only(left: 10.w, bottom: 14.h),
                child: Text(
                  widget.name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23.sp),
                ),
              ),
            ],
          ),
        ),
      
        // chat body
        body: Column( 
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
      
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30.r),
                    topRight: Radius.circular(30.r),
                  ),
                ),
                child: StreamBuilder<QuerySnapshot>(
                  stream:provider.fetchMessages(),
                          
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
      
                    final messages = snapshot.data!.docs;
      
                    // ✅ scroll to bottom when new messages come
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                    provider.scrollToBottom();
                    });
      
                    return ListView.builder(    
                      controller: provider.scrollController,
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final msg = messages[index];
                        final isSender = msg["senderId"] ==provider.currentUser.uid;
                        final timestamp =
                            msg["timeStamp"] != null
                                ? (msg["timeStamp"] as Timestamp).toDate()
                                : null;
      
                        return isSender
                            ? SenderMessageBubble(
                              text: msg["text"],
                              time: timestamp,
                            )
                            : ReceiverMessageBubble(
                              text: msg["text"],
                              time: timestamp,
                            );
                      },
                    );
                  },
                ),
              ),
            ),
      
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _messageController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'message',
                  suffixIcon: InkWell(
                    onTap: () {
                      provider.sendMessage(_messageController.text);
                      _messageController.clear();
                      context.read<ChatProvider>().fetchChats();
                    },
                    child: Icon(Icons.send),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
        }
      )
    );
  }
}

class SenderMessageBubble extends StatelessWidget {
  final String text;
  final DateTime? time;

  const SenderMessageBubble({super.key, required this.text, this.time});

  @override
  Widget build(BuildContext context) {
    final formattedTime =
        time != null ? DateFormat('hh:mm a').format(time!) : "";
    return Align(
      alignment: Alignment.topRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 239, 92, 131),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.r),
                topRight: Radius.circular(10.r),
                bottomLeft: Radius.circular(10.r),
              ),
            ),
            child: Text(text, style: TextStyle(color: Colors.white)),
          ),
          Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: Text(
              formattedTime,
              style: TextStyle(fontSize: 10.sp, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}

class ReceiverMessageBubble extends StatelessWidget {
  final String text;
  final DateTime? time;

  const ReceiverMessageBubble({super.key, required this.text, this.time});

  @override
  Widget build(BuildContext context) {
    final formattedTime =
        time != null ? DateFormat('hh:mm a').format(time!) : "";
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 169, 168, 168),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.r),
                topRight: Radius.circular(10.r),
                bottomRight: Radius.circular(10.r),
              ),
            ),
            child: Text(text, style: TextStyle(color: Colors.white)),
          ),
          Padding(
            padding: EdgeInsets.only(left: 8.w),

            child: Text(
              formattedTime,
              style: TextStyle(fontSize: 10.sp, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}


// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';

// class Singlechat extends StatefulWidget {
//   final String name;
//   final String firstletter;
//   final String receiverId;

//   const Singlechat({
//     super.key,
//     required this.name,
//     required this.firstletter,
//     required this.receiverId,
//   });

//   @override
//   State<Singlechat> createState() => _SinglechatState();
// }

// class _SinglechatState extends State<Singlechat> {
//   final TextEditingController _messageController = TextEditingController();
//   final User currentUser = FirebaseAuth.instance.currentUser!;

//   late String chatId;
//   final ScrollController _scrollController = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     // Create unique chatId (sorted UIDs)
//     List<String> ids = [currentUser.uid, widget.receiverId];
//     ids.sort();
//     chatId = ids.join("_");
//   }

//   Future<void> sendMessage() async {
//     if (_messageController.text.trim().isEmpty) return;

//     await FirebaseFirestore.instance
//         .collection("chats")
//         .doc(chatId)
//         .collection("messages")
//         .add({
//           "senderId": currentUser.uid,
//           "receiverId": widget.receiverId,
//           "text": _messageController.text.trim(),
//           "timeStamp": FieldValue.serverTimestamp(),
//         });

//     _messageController.clear();
//     _scrolltoBottom();
//   }

//   void _scrolltoBottom() {
//     if (_scrollController.hasClients) {
//       _scrollController.animateTo(
//         _scrollController.position.maxScrollExtent,
//         duration: Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color.fromARGB(255, 234, 233, 233),
//       resizeToAvoidBottomInset: true,
//       appBar: AppBar(
//         backgroundColor: const Color.fromARGB(255, 234, 233, 233),
//         toolbarHeight: 110.h,
//         elevation: 0,
//         leading: Padding(
//           padding: EdgeInsets.only(left: 8.w, top: 8.h, bottom: 8.h),
//           child: Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               shape: BoxShape.circle,
//             ),
//             child: GestureDetector(
//               onTap: () {
//                 Navigator.pop(context);
//               },
//               child: Icon(Icons.arrow_back),
//             ),
//           ),
//         ),
//         title: Row(
//           children: [
//             CircleAvatar(radius: 28.r, child: Text(widget.firstletter)),
//             Padding(
//               padding: EdgeInsets.only(left: 10.w, bottom: 14.h),
//               child: Text(
//                 widget.name,
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 23.sp),
//               ),
//             ),
//           ],
//         ),
//       ),

//       // chat body
//       body: Column(
//         children: [
//           Expanded(
//             child: Container(
//               width: double.infinity,

//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(30.r),
//                   topRight: Radius.circular(30.r),
//                 ),
//               ),
//               child: StreamBuilder(
//                 stream:
//                     FirebaseFirestore.instance
//                         .collection("chats")
//                         .doc(chatId)
//                         .collection("messages")
//                         .orderBy("timeStamp", descending: false)
//                         .snapshots(),
//                 builder: (context, snapshot) {
//                   if (!snapshot.hasData) {
//                     return const Center(child: CircularProgressIndicator());
//                   }

//                   final messages = snapshot.data!.docs;

//                   // ✅ scroll to bottom when new messages come
//                   WidgetsBinding.instance.addPostFrameCallback((_) {
//                     _scrolltoBottom();
//                   });

//                   return ListView.builder(
//                     // reverse: true,
//                     controller: _scrollController,
//                     itemCount: messages.length,
//                     itemBuilder: (context, index) {
//                       final msg = messages[index];
//                       final isSender = msg["senderId"] == currentUser.uid;
//                       final timestamp =
//                           msg["timeStamp"] != null
//                               ? (msg["timeStamp"] as Timestamp).toDate()
//                               : null;

//                       return isSender
//                           ? SenderMessageBubble(
//                             text: msg["text"],
//                             time: timestamp,
//                           )
//                           : ReceiverMessageBubble(
//                             text: msg["text"],
//                             time: timestamp,
//                           );
//                     },
//                   );
//                 },
//               ),
//             ),
//           ),

//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextFormField(
//               controller: _messageController,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(),
//                 hintText: 'message',
//                 suffixIcon: InkWell(
//                   onTap: sendMessage,
//                   child: Icon(Icons.send),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class SenderMessageBubble extends StatelessWidget {
//   final String text;
//   final DateTime? time;

//   const SenderMessageBubble({super.key, required this.text, this.time});

//   @override
//   Widget build(BuildContext context) {
//     final formattedTime =
//         time != null ? DateFormat('hh:mm a').format(time!) : "";
//     return Align(
//       alignment: Alignment.topRight,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           Container(
//             margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
//             padding: EdgeInsets.all(12.w),
//             decoration: BoxDecoration(
//               color: Color.fromARGB(255, 239, 92, 131),
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(10.r),
//                 topRight: Radius.circular(10.r),
//                 bottomLeft: Radius.circular(10.r),
//               ),
//             ),
//             child: Text(text, style: TextStyle(color: Colors.white)),
//           ),
//           Padding(
//             padding: EdgeInsets.only(right: 8.w),
//             child: Text(
//               formattedTime,
//               style: TextStyle(fontSize: 10.sp, color: Colors.black),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class ReceiverMessageBubble extends StatelessWidget {
//   final String text;
//   final DateTime? time;

//   const ReceiverMessageBubble({super.key, required this.text, this.time});

//   @override
//   Widget build(BuildContext context) {
//     final formattedTime =
//         time != null ? DateFormat('hh:mm a').format(time!) : "";
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
//             padding: EdgeInsets.all(12.w),
//             decoration: BoxDecoration(
//               color: Color.fromARGB(255, 169, 168, 168),
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(10.r),
//                 topRight: Radius.circular(10.r),
//                 bottomRight: Radius.circular(10.r),
//               ),
//             ),
//             child: Text(text, style: TextStyle(color: Colors.white)),
//           ),
//           Padding(
//             padding: EdgeInsets.only(left: 8.w),

//             child: Text(
//               formattedTime,
//               style: TextStyle(fontSize: 10.sp, color: Colors.black),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
