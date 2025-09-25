import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:suggest/api/firestorage_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:suggest/api/mysql_api.dart';
import 'package:suggest/widget/button_widget.dart';
import 'package:suggest/widget/textform_widget.dart';
import 'package:suggest/widget/textformbody_widget.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:suggest/model/user_model.dart';
import 'package:suggest/utils.dart';

// List<Map> _categoryJson = [
//   {"id": '1', "name": "ร้านอาหาร"},
//   {"id": '2', "name": "สถานที่ท่องเที่ยว"},
//   {"id": '3', "name": "ที่พัก"}
// ];

class BoardAdd extends StatefulWidget {
  final UserModel my_account;

  BoardAdd({Key? key, required this.my_account}) : super(key: key);
  @override
  _BoardAdd createState() => _BoardAdd();
}

class _BoardAdd extends State<BoardAdd> {
  //ประกาศตัวแปร
  final _formKey = GlobalKey<FormState>();
  String? header, body;

  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  final picker = ImagePicker();
  String imagePath = '';
  //CroppedFile? croppedFile;

  @override
  void initState() {
    super.initState();
    titleController.addListener(() => setState(() {}));
    bodyController.addListener(() => setState(() {}));

    titleController.text = '';
    bodyController.text = '';
  }

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();

    super.dispose();
  }

  @override // แสดง UI
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('เพิ่มข่าวสาร'),
        ),
        body: SingleChildScrollView(
          child: Form(
              key: _formKey,
              child: Container(
                margin: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    buildImageAsset(),
                    const SizedBox(height: 5),
                    buildTitle(),
                    const SizedBox(height: 5),
                    buildBody(),
                    // const SizedBox(height: 5),
                    // buildCategory(),
                    const SizedBox(height: 10),
                    buildButton(),
                  ],
                ),
              )),
        ));
  }

  Widget buildImageAsset() => Column(
        children: [
          imagePath != ''
              ? Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 150,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Image.file(
                        File(imagePath),
                        height: 150,
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 8.0,
                      child: CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.black,
                        child: GestureDetector(
                            onTap: () => setState(() {
                                  imagePath = '';
                                }),
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 12,
                            )),
                      ),
                    ),
                  ],
                )
              : GestureDetector(
                  onTap: () => chooseGallery(context),
                  child: Container(
                    margin: const EdgeInsets.all(5),
                    child: DottedBorder(
                      borderType: BorderType.RRect,
                      radius: const Radius.circular(10),
                      dashPattern: const [10, 4],
                      strokeCap: StrokeCap.round,
                      child: Container(
                        width: double.infinity,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.folder_open,
                              size: 40,
                            ),
                            const SizedBox(height: 15),
                            Text(
                              'เลือกรูป',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey.shade400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )),
        ],
      );

  Widget buildTitle() => TextFormWidget(
        text: 'ชื่อหัวเรื่อง',
        readOnly: false,
        controller: titleController,
        type: TextInputType.text,
        inputFormat: [],
      );

  // TextFormField(
  //       maxLines: 1,
  //       initialValue: header,
  //       onChanged: (header) => setState(() => this.header = header),
  //       validator: (header) {
  //         if (header!.isEmpty) {
  //           return 'กรุณาใส่ชื่อหัวเรื่อง';
  //         }
  //         return null;
  //       },
  //       decoration: const InputDecoration(
  //         border: OutlineInputBorder(),
  //         labelText: 'ชื่อหัวเรื่อง',
  //       ),
  //     );

  Widget buildBody() => TextFormBodyWidget(
        text: 'รายละเอียด',
        readOnly: false,
        controller: bodyController,
        type: TextInputType.text,
        inputFormat: [],
      );

  // Widget buildCategory() => Container(
  //     width: double.infinity,
  //     height: 50,
  //     decoration: BoxDecoration(
  //         border: Border.all(width: 2, color: const Color(0x6B57636C)),
  //         borderRadius: BorderRadius.circular(12)),
  //     child: DropdownButtonHideUnderline(
  //       child: ButtonTheme(
  //         alignedDropdown: true,
  //         child: DropdownButton<String>(
  //           isDense: true,
  //           isExpanded: true,
  //           hint: Text('กรุณาเลือกหมวดหมู่'),
  //           value: _category,
  //           onChanged: (String? newValue) {
  //             setState(() {
  //               _category = newValue.toString().trim();
  //             });
  //           },
  //           items: ["ร้านอาหาร", "สถานที่ท่องเที่ยว", "ที่พัก"]
  //               .map((e) => DropdownMenuItem(
  //                     child: Container(
  //                       alignment: Alignment.center,
  //                       child: Row(
  //                         children: [Text(e)],
  //                       ),
  //                     ),
  //                     value: e,
  //                   ))
  //               .toList(),
  //         ),
  //       ),
  //     ));

  //  Container(
  //       width: double.infinity,
  //       height: 50,
  //       decoration: BoxDecoration(
  //           border: Border.all(width: 1, color: Colors.grey),
  //           borderRadius: BorderRadius.circular(0)),
  //       child: DropdownButtonHideUnderline(
  //         child: ButtonTheme(
  //           alignedDropdown: true,
  //           child: DropdownButton<String>(
  //             isDense: true,
  //             hint: const Text('กรุณาเลือกหมวดหมู่'),
  //             value: _category,
  //             onChanged: (String? newValue) {
  //               setState(() {
  //                 _category = newValue.toString().trim();
  //                 print(_category);
  //               });
  //             },
  //             items: _categoryJson.map((Map map) {
  //               return DropdownMenuItem<String>(
  //                 value: map["name"].toString(),
  //                 child: Row(
  //                   children: <Widget>[
  //                     Container(
  //                         margin: EdgeInsets.only(left: 10),
  //                         child: Text(map["name"])),
  //                   ],
  //                 ),
  //               );
  //             }).toList(),
  //           ),
  //         ),
  //       ),
  //     );

  Widget buildButton() => ButtonWidget(
      label: 'เพิ่มกระทู้', onPressed: () => save_data(), color: Colors.blue);

  // SizedBox(
  //       width: double.infinity,
  //       child: ElevatedButton(
  //         style: ButtonStyle(
  //           backgroundColor: MaterialStateProperty.all(Colors.blue),
  //         ),
  //         onPressed: () => save_data(),
  //         child: const Text('เพิ่มกระทู้',
  //             style: TextStyle(
  //                 fontSize: 18,
  //                 color: Colors.white,
  //                 fontWeight: FontWeight.w600,
  //                 letterSpacing: 0.5)),
  //       ),
  //     );

  Future chooseGallery(BuildContext context) async {
    return await showDialog(
        context: context,
        barrierDismissible: true,
        builder: (BuildContext context) {
          return SimpleDialog(
            title: const Text(
              '⭐ กรุณาเลือกรายการ',
              style: TextStyle(fontSize: 18),
            ),
            children: <Widget>[
              SimpleDialogOption(
                onPressed: () async {
                  Navigator.of(context).pop(false);

                  final pickedFile =
                      await picker.pickImage(source: ImageSource.camera);
                  CropImageDialog(pickedFile);
                },
                child: const Text(
                  'ถ่ายรูป',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              SimpleDialogOption(
                onPressed: () async {
                  Navigator.of(context).pop(false);

                  final pickedFile =
                      await picker.pickImage(source: ImageSource.gallery);
                  CropImageDialog(pickedFile);
                },
                child: const Text(
                  'เลือกรูป',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          );
        });
  }

  void CropImageDialog(XFile? pickedFile) async {
    if (pickedFile != null) {
      setState(() {
        imagePath = pickedFile.path;
        print(pickedFile.path);
      });
    }
  }

  void save_data() async {
    FocusScope.of(context).unfocus();
    final title = titleController.text.trim();
    final body = bodyController.text.trim();

    if (title.isEmpty) {
      Utils.showToast(context, 'กรุณาใส่ชื่อก่อน', Colors.red);
      return;
    }

    if (body.isEmpty) {
      Utils.showToast(context, 'กรุณาใส่รายละเอียดก่อน', Colors.red);
      return;
    }

    if (imagePath == '') {
      Utils.showToast(context, 'กรุณาใส่รูปก่อน', Colors.red);
      return;
    }

    print(imagePath);

    EasyLoading.show(status: 'กรุณารอสักครู่...');

    var id = DateTime.now().millisecondsSinceEpoch.toString();
    var photo = await FireStorageApi.uploadPhoto(File(imagePath), 'Board');

    final docBoard =
        FirebaseFirestore.instance.collection('suggest_board').doc(id);
    await docBoard.set({
      'board_id': id,
      'body': body,
      'dateTime': DateTime.now(),
      'category': "fitness",
      'title': title,
      'photo': photo,
      'user_id': widget.my_account.user_id
    });
    if (Platform.isAndroid) {
      final deviceInfo = DeviceInfoPlugin();
      final androidInfo = await deviceInfo.androidInfo;

      final isEmulator = androidInfo.isPhysicalDevice == false;
      if (isEmulator) {
        await MySQLApi.postData('/board/', {
          'board_id': id,
          'body': body,
          'dateTime': DateTime.now().millisecondsSinceEpoch.toString(),
          'category': "fitness",
          'title': title,
          'photo': photo,
          'user_id': widget.my_account.user_id
        });
      }
    }

    Navigator.of(context).pop(false);
    EasyLoading.dismiss();
  }
}
