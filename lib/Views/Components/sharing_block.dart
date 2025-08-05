import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wpw/Controllers/order_controller.dart';
import 'package:wpw/styles.dart';
import 'package:path/path.dart' as path;

class SharingBlock extends StatefulWidget {
  final int orderId;
  final bool toHome;

  const SharingBlock({super.key, required this.orderId, this.toHome = false});

  @override
  State<SharingBlock> createState() => _SharingBlockState();
}

class _SharingBlockState extends State<SharingBlock> {
  final ImagePicker _picker = ImagePicker();
  List<File> _mediaFiles = [];
  OrderController orderController = OrderController();
  TextEditingController about = TextEditingController();
  bool isLoading = false;
  bool goHome = false;

  Future<File> _saveFileLocally(File file) async {
    final directory = await getApplicationDocumentsDirectory();
    final newPath = '${directory.path}/${path.basename(file.path)}';
    return file.copy(newPath);
  }

  Future<void> _captureMedia(ImageSource source, {bool isVideo = false}) async {
    final XFile? pickedFile = isVideo
        ? await _picker.pickVideo(source: source) // Capture Video
        : await _picker.pickImage(source: source); // Capture Photo

    if (pickedFile != null) {
      File savedFile = await _saveFileLocally(File(pickedFile.path));
      setState(() {
        _mediaFiles.add(savedFile);
      });
    }
  }

  void _showMediaOptions() {
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, setModalState) {
          return Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Take Photo'),
                onTap: () {
                  Navigator.pop(context);
                  _captureMedia(ImageSource.camera, isVideo: false);
                },
              ),
              ListTile(
                leading: const Icon(Icons.videocam),
                title: const Text('Record Video'),
                onTap: () {
                  Navigator.pop(context);
                  _captureMedia(ImageSource.camera, isVideo: true);
                },
              ),
            ],
          );
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffE5E5E5),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(25, 40, 25, 40),
        child: !goHome
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Do you want to share with us some additional information about the project?',
                    style: Platform.isIOS
                        ? const TextStyle(fontSize: 18, fontFamily: 'SFProHeavy')
                        : const TextStyle(fontSize: 18, fontFamily: 'PoppinsBold'),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  const Text('Tell us more about the project'),
                  TextField(
                    keyboardType: TextInputType.multiline,
                    minLines: 2,
                    maxLines: 5,
                    controller: about,
                    decoration: InputDecoration(
                      hintText: 'Write a short description of the project',
                      filled: true,
                      fillColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: BorderSide(
                            color: Platform.isIOS ? const Color(0xffE5E5E5) : Colors.black,
                            // Gray border
                            width: Platform.isIOS ? 1 : 2,
                          )),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Color(0xffE5E5E5),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text('Share with us the images/video of the current situation'),
                  Row(
                    children: [
                      SizedBox(
                        width: 75,
                        height: 75,
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: GestureDetector(
                            onTap: () {
                              _showMediaOptions();
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                  border: Platform.isAndroid ? Border.all(color: Colors.black, width: 2) : null),
                              child: Icon(
                                Icons.camera_alt_outlined,
                                color: Platform.isIOS ? Colors.black : Colors.black45,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 75,
                        height: 75,
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: GestureDetector(
                            onTap: () {
                              _captureMedia(ImageSource.gallery, isVideo: false);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                  border: Platform.isAndroid ? Border.all(color: Colors.black, width: 2) : null),
                              child: Icon(Icons.file_upload_outlined,
                                  color: Platform.isIOS ? Colors.black : Colors.black45),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      // Prevent scrolling
                      shrinkWrap: true,
                      // Adjust size dynamically
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4, // 4 items per row
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 1, // Square items
                      ),
                      itemCount: _mediaFiles.length,
                      itemBuilder: (context, index) {
                        File file = _mediaFiles[index];
                        return (file.path.endsWith('.mp4') || file.path.endsWith('.MOV'))
                            ? const Icon(Icons.videocam, size: 50, color: Colors.blue)
                            : Image.file(file, fit: BoxFit.cover);
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  ElevatedButton(
                      style: Styles.iOSButtonStyle,
                      onPressed: !isLoading
                          ? () async {
                              if (_mediaFiles.isNotEmpty || about.text.isNotEmpty) {
                                setState(() {
                                  isLoading = true;
                                });
                                bool response = await orderController.updateOrderDescription(
                                    widget.orderId, about.text, _mediaFiles);
                                setState(() {
                                  isLoading = false;
                                });

                                about.text = '';
                                _mediaFiles = [];
                                if (response) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        backgroundColor: Colors.green,
                                        content: Text(
                                          'Descriptions added successfully',
                                          textAlign: TextAlign.center,
                                        )),
                                  );

                                  if (widget.toHome == true) {
                                    setState(() {
                                      goHome = true;
                                    });
                                  }
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        backgroundColor: Colors.red,
                                        content: Text(
                                          'An error as occured, please try again later',
                                          textAlign: TextAlign.center,
                                        )),
                                  );
                                }
                              }
                            }
                          : null,
                      child: !isLoading
                          ? Text(
                              Platform.isIOS ? 'Submit' : 'SUBMIT',
                              style: Platform.isAndroid ? Styles.androidButtonTextStyle : null,
                            )
                          : const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(),
                            ))
                ],
              )
            : ElevatedButton(
                style: Styles.iOSButtonStyle,
                onPressed: !isLoading
                    ? () {
                        Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
                      }
                    : null,
                child: !isLoading
                    ? Text(
                        Platform.isIOS ? 'Go to Home' : 'GO TO HOME',
                        style: Platform.isAndroid ? Styles.androidButtonTextStyle : null,
                      )
                    : const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(),
                      )),
      ),
    );
  }
}
