import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:suggest/api/cloudfirestore_api.dart';
import 'package:suggest/model/board.dart';
import 'package:suggest/model/favorite.dart';
import 'package:suggest/model/comment.dart';
import 'package:suggest/model/place.dart';
import 'package:suggest/model/user_model.dart';
import 'package:suggest/page/board/board_edit.dart';
import 'package:suggest/page/full_image.dart';
import 'package:suggest/page/user/rating/rating_add.dart';
import 'package:suggest/direction/map_direction.dart';

import 'package:suggest/widget/comment_widget.dart';
import 'package:suggest/widget/heart_animation_widget.dart';

class BoardDetail extends StatelessWidget {
  final Board board;
  final UserModel my_account;

  BoardDetail({Key? key, required this.board, required this.my_account})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("กระทู้"),
          actions: [
            my_account.user_id == board.user_id
                ? my_account.type != 'admin'
                    ? GestureDetector(
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (BuildContext context) => BoardEdit(
                                  board: board, my_account: my_account),
                            )),
                        child: Center(
                          child: Container(
                              margin: const EdgeInsets.only(right: 10),
                              child: const Text("แก้ไข")),
                        ))
                    : Container()
                : Container()
          ],
        ),
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FullImage(
                            photo: board.photo,
                          ),
                        )),
                    child: Center(
                      child: Builder(
                        builder: (BuildContext context) => CachedNetworkImage(
                            imageUrl: board.photo,
                            imageBuilder: (context, imageProvider) =>
                                Image.network(
                                  board.photo,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: 200,
                                ),
                            placeholder: (context, url) =>
                                const CircularProgressIndicator(),
                            errorWidget: (context, url, error) => Image.asset(
                                  'assets/no_image.jpg',
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: 150,
                                )),
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                          child: Text(board.title,
                              textAlign: TextAlign.start,
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                              )),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          child: Text(
                            "หมวดหมู่ : สถานที่ออกกำลังกาย",
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                          child: const Divider(),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                          child: Text(
                            board.body,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ));
  }
}
