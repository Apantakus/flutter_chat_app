import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class MessageTextField extends StatefulWidget {
 final String currentID;
 final String friendId;

 MessageTextField({required this.friendId, required this.currentID});

  @override
  State<MessageTextField> createState() => _MessageTextFieldState();
}

class _MessageTextFieldState extends State<MessageTextField> {
  TextEditingController _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsetsDirectional.all(8),
      child: Row(
        children: [
          Expanded(child: TextField(
            controller: _controller,
            decoration: InputDecoration(
              labelText: "Type your message",
              fillColor: Colors.grey[100],
              filled:  true,
              border: OutlineInputBorder(
                borderSide: BorderSide(width: 0),
                gapPadding: 10,
                borderRadius: BorderRadius.circular(25)
              )
            ),
          )),
          SizedBox(width: 20,),
          GestureDetector(onTap: () async{
            String message = _controller.text;
            _controller.clear();
            await FirebaseFirestore.instance.collection('users').doc(widget.currentID).
            collection('messages').doc(widget.friendId).collection('chats').add({
              "senderId": widget.currentID,
              "receiverId": widget.friendId,
              'message':message,
              'type': "text",
              'date': DateTime.now(),
            }).then((value){
              //saving to sender
              FirebaseFirestore.instance.collection('users').doc(widget.currentID).
              collection('messages').doc(widget.friendId).set({
                'last_message':message,
              });
            });
            //saving for receiver
            await FirebaseFirestore.instance.collection('users').doc(widget.friendId).
            collection('messages').doc(widget.currentID).set({
              "senderId": widget.currentID,
              "receiverId": widget.friendId,
              "message":message,
              'type': "text",
              'date': DateTime.now(),
            }).then((value){
              FirebaseFirestore.instance.collection('users').doc(widget.friendId).
              collection('messages').doc(widget.currentID).set({
                'last_message':message,
              });
            });
          },
          child: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.green
            ),
            child: Icon(Icons.send, color: Colors.white,),
          ),
          )
        ],
      ),
    );
  }
}
