import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_application1/screens/auth_screen.dart';
import 'package:flutter_chat_application1/screens/chat_screen.dart';
import 'package:flutter_chat_application1/screens/search_screen.dart';
import 'package:flutter_chat_application1/services/auth_method.dart';

import '../models/user_model.dart';


class HomeScreen extends StatefulWidget {
  UserModel user;
  HomeScreen(this.user);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home"),centerTitle: true,
      foregroundColor: Colors.white,
      backgroundColor: Colors.teal,actions: [
        IconButton(onPressed: () {
          GoogleSignInService.signOut(context);
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=> AuthScreen()), (route)  => false);
        }, icon: Icon(Icons.logout)),
        ],
      ),
      body: StreamBuilder(
          stream: FirebaseFirestore.instance.collection('users').doc(widget.user.uid).
          collection('messages').snapshots(),
          builder: (context, AsyncSnapshot snapshot) {
            if(snapshot.hasData){
              if(snapshot.data.docs.length < 1){
                return Center(
                  child: Text("No Chats Available"),
                );
              }
              return ListView.builder(
                  itemCount:  snapshot.data.docs.length,
                  itemBuilder: (context, index) {
                    var friendID = snapshot.data.docs[index].id;
                    var lastMessage = snapshot.data.docs[index]['last_message'];
                    return FutureBuilder(
                        future: FirebaseFirestore.instance.collection("users").doc(friendID).get(),
                        builder: (context, AsyncSnapshot asyncSnapshot) {
                          if (asyncSnapshot.hasData) {
                            var friend = asyncSnapshot.data;
                            return ListTile(
                              leading: CircleAvatar(
                                child: Image.network(friend['photoURL']),
                              ),
                              title: Text(friend['name']),
                              subtitle: Container(
                                child: Text("$lastMessage", style: TextStyle(
                                  color: Colors.grey
                                ), overflow: TextOverflow.ellipsis,),
                              ),
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(
                                    builder: (context)=> ChatScreen(
                                        currentUser: widget.user,
                                        friendId: friend['uid'],
                                        friendImage: friend['photoURL'],
                                        friendName: friend['name'])));
                              },

                            );
                          } return LinearProgressIndicator();

                        });
                  });
            }

            return Center(child: CircularProgressIndicator(),);
          }),
      floatingActionButton: FloatingActionButton(onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>SearchScreen(widget.user)));
      },
      child: Icon(Icons.search),
      ),
    );
  }
}
