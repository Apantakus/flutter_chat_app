import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_application1/widgets/message_text_field.dart';
import 'package:flutter_chat_application1/widgets/single_message.dart';

import '../models/user_model.dart';

class ChatScreen extends StatelessWidget {
  final UserModel currentUser;
  final String friendId;
  final String friendName;
  final String friendImage;
  
  ChatScreen({
    required this.currentUser, 
    required this.friendId, 
    required this.friendImage,
    required this.friendName
});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: CachedNetworkImage(
                  placeholder: (context, url)=>CircularProgressIndicator(),
                  errorWidget: (context, url, error)=>Icon(Icons.error,),
                  height: 40,
                  imageUrl: friendImage)
            ),
            SizedBox(width: 5,),
            Text(friendName, style: TextStyle(fontSize: 20),)
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(child: Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              ),
            ),
            //displaying the sent messages and ordering by when they are sent
            child: StreamBuilder(
                stream: FirebaseFirestore.instance.collection('users').
                doc(currentUser.uid).collection('messages').doc(friendId).
                collection('chats').orderBy("date").snapshots(),
                builder: (context, AsyncSnapshot snapshot){
                  if(snapshot.hasData) {
                    if (snapshot.data.docs.length < 1) {
                      return Center(
                        child: Text("Say hi"),
                      );
                    }
                    return  ListView.builder(
                        itemCount: snapshot.data.docs.length,
                        reverse: true,
                        physics: BouncingScrollPhysics(),
                        itemBuilder: (context, index) {
                          bool isMe = snapshot.data.docs[index]['senderId'] == currentUser.uid;
                          return SingleMessage(
                              message: snapshot.data.docs[index]['message'],
                              isMe: isMe);
                        });
                  } return Center(
                    child: CircularProgressIndicator(),
                  );
                }),
          )),
          MessageTextField(
              friendId: friendId,
              currentID: currentUser.uid),
        ],
      ),
    );
  }
}
