import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wpw/Views/Components/custom_radio_button.dart';
import 'package:wpw/Views/Components/step_progress_indicator.dart';
import 'package:wpw/globals.dart' as globals;
import 'package:wpw/styles.dart';
import 'package:path/path.dart' as path;

class ProjectInformation extends StatefulWidget {
  const ProjectInformation({super.key});

  @override
  State<ProjectInformation> createState() => _ProjectInformationState();
}

class _ProjectInformationState extends State<ProjectInformation> {
  TextEditingController about = TextEditingController();
  TextEditingController size = TextEditingController();
  TextEditingController dateController = TextEditingController();
  String measure = 'm2';
  final ImagePicker _picker = ImagePicker();
  List<File> _mediaFiles = [];
  List<File> _permitFiles = [];
  DateTime startDate = DateTime.now();
  final projectForm = GlobalKey<FormState>();

  Future<File> _saveFileLocally(File file) async {
    final directory = await getApplicationDocumentsDirectory();
    final newPath = '${directory.path}/${path.basename(file.path)}';
    return file.copy(newPath);
  }

  Future<void> _captureMedia(ImageSource source, int type,
      {bool isVideo = false}) async {
    final XFile? pickedFile = isVideo
        ? await _picker.pickVideo(source: source) // Capture Video
        : await _picker.pickImage(source: source); // Capture Photo

    if (pickedFile != null) {
      File savedFile = await _saveFileLocally(File(pickedFile.path));
      if (type == 0) {
        setState(() {
          _mediaFiles.add(savedFile);
        });
      } else {
        setState(() {
          _permitFiles.add(savedFile);
        });
      }
    }
  }

  void _showMediaOptions(int type) {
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
                  _captureMedia(ImageSource.camera, type, isVideo: false);
                },
              ),
              ListTile(
                leading: const Icon(Icons.videocam),
                title: const Text('Record Video'),
                onTap: () {
                  Navigator.pop(context);
                  _captureMedia(ImageSource.camera, type, isVideo: true);
                },
              ),
            ],
          );
        });
      },
    );
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: startDate,
        firstDate: DateTime.now(),
        lastDate: DateTime(2101));
    if (picked != null && picked != startDate) {
      setState(() {
        startDate = picked;
        dateController.text = startDate.toLocal().toString().split(' ')[0];
      });
      globals.startDate = dateController.text;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          centerTitle: true,
          title: Platform.isIOS
              ? const Text('Project Information')
              : const Text(
                  'Project Information',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 20,
                ),
                if (Platform.isIOS)
                  LinearProgressIndicator(
                    value: 0.5,
                    backgroundColor: const Color(0xffE5E5E5),
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(15),
                  ),
                if (Platform.isAndroid)
                  const StepProgressIndicator(
                    strokeWidth: 2,
                    totalSteps: 2,
                  ),
                const SizedBox(
                  height: 35,
                ),
                const Text(
                  "Ready to bring your vision to life? We're eager to hear about your project! Please take a moment to fill out the form below with some details about your painting project.",
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 20,
                ),
                Form(
                    key: projectForm,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Tell us more about the project'),
                        const SizedBox(
                          height: 5,
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Description is required';
                            }
                            return null;
                          },
                          keyboardType: TextInputType.multiline,
                          minLines: 2,
                          maxLines: 5,
                          controller: about,
                          decoration: Platform.isIOS
                              ? Styles.inputBasicsIos
                              : Styles.inputBasicsAndroid.copyWith(
                              hintText: 'Write a short description of the project',
                              contentPadding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                              hintStyle: const TextStyle(
                                  color: Colors.black45,fontSize: 14),
                              fillColor: size.text.isNotEmpty
                                  ? Colors.grey[300]
                                  : Colors.white,
                              enabledBorder: OutlineInputBorder(
                                borderRadius:
                                BorderRadius.circular(12.0),
                                borderSide: BorderSide(
                                  color: size.text.isNotEmpty
                                      ? Colors.black
                                      : Colors.grey,
                                  width: size.text.isNotEmpty
                                      ? 4
                                      : 2,
                                ),
                              )
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        const Text('Size'),
                        const SizedBox(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                                child: TextFormField(
                              controller: size,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly, // Prevent decimals
                                  ],
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Size is required';
                                }
                                if (int.tryParse(value) == null) {
                                  return 'Size must be a number';
                                }

                                return null;
                              },
                              keyboardType: TextInputType.number,
                              decoration: Platform.isIOS
                                  ? Styles.inputBasicsIos
                                  : Styles.inputBasicsAndroid.copyWith(
                                  hintText: 'Size',
                                  contentPadding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                                  hintStyle: const TextStyle(
                                      color: Colors.black45,fontSize: 14),
                                  fillColor: size.text.isNotEmpty
                                      ? Colors.grey[300]
                                      : Colors.white,
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius:
                                    BorderRadius.circular(12.0),
                                    borderSide: BorderSide(
                                      color: size.text.isNotEmpty
                                          ? Colors.black
                                          : Colors.grey,
                                      width: size.text.isNotEmpty
                                          ? 4
                                          : 2,
                                    ),
                                  )
                              ),
                            )),
                            Flexible(
                                child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CustomRadioButton(
                                  value: 'm2',
                                  groupValue: measure,
                                  onChanged: (value) {
                                    setState(() {
                                      measure = value;
                                    });
                                    globals.measure = measure;
                                  },
                                ),
                                const Text('m²'),
                                const SizedBox(width: 10), // Spacing
                                CustomRadioButton(
                                  value: 'sq_ft',
                                  groupValue: measure,
                                  onChanged: (value) {
                                    setState(() {
                                      measure = value;
                                    });
                                    globals.measure = measure;
                                  },
                                ),
                                const Text('sq ft'),
                              ],
                            )),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        const Text('Share with us the reference images'),
                        Row(
                          children: [
                            SizedBox(
                              width: 60,
                              height: 60,
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: GestureDetector(
                                  onTap: () {
                                    _showMediaOptions(0);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(15),
                                        border: Platform.isAndroid
                                            ? Border.all(
                                                color: Colors.black, width: 2)
                                            : null),
                                    child: Icon(
                                      Icons.camera_alt_outlined,
                                      color: Platform.isIOS
                                          ? Colors.black
                                          : Colors.black45,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 60,
                              height: 60,
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: GestureDetector(
                                  onTap: () {
                                    _captureMedia(ImageSource.gallery, 0,
                                        isVideo: false);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(15),
                                        border: Platform.isAndroid
                                            ? Border.all(
                                                color: Colors.black, width: 2)
                                            : null),
                                    child: Icon(Icons.file_upload_outlined,
                                        color: Platform.isIOS
                                            ? Colors.black
                                            : Colors.black45),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                         Container(
                          padding:    _mediaFiles.length>0? EdgeInsets.all(8):EdgeInsets.zero,
                          child: GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4, // 4 items per row
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                              childAspectRatio: 1, // Square items
                            ),
                            itemCount: _mediaFiles.length,
                            itemBuilder: (context, index) {
                              File file = _mediaFiles[index];
                              return (file.path.endsWith('.mp4') ||
                                      file.path.endsWith('.MOV'))
                                  ? const Icon(Icons.videocam,
                                      size: 40, color: Colors.blue)
                                  : Image.file(file, fit: BoxFit.cover);
                            },
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        const Text('Share with us the permits'),
                        Row(
                          children: [
                            SizedBox(
                              width: 60,
                              height: 60,
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: GestureDetector(
                                  onTap: () {
                                    _captureMedia(ImageSource.gallery, 1,
                                        isVideo: false);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: Colors.grey[200],
                                        borderRadius: BorderRadius.circular(15),
                                        border: Platform.isAndroid
                                            ? Border.all(
                                                color: Colors.black, width: 2)
                                            : null),
                                    child: Icon(Icons.file_upload_outlined,
                                        color: Platform.isIOS
                                            ? Colors.black
                                            : Colors.black45),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        _permitFiles.length>0?
                        Container(
                          padding: const EdgeInsets.all(8),
                          child: GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4, // 4 items per row
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                              childAspectRatio: 1, // Square items
                            ),
                            itemCount: _permitFiles.length,
                            itemBuilder: (context, index) {
                              File file = _permitFiles[index];

                              return (file.path.endsWith('.mp4') ||
                                      file.path.endsWith('.MOV'))
                                  ? const Icon(Icons.videocam,
                                      size: 40, color: Colors.blue)
                                  : Image.file(file, fit: BoxFit.cover);
                            },

                          ),
                        ):SizedBox(),
                        const Text('When do you want a project to start ?'),
                        const SizedBox(
                          height: 10,
                        ),
                        TextFormField(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Start date is required';
                            }
                            return null;
                          },
                          controller: dateController,
                          decoration: Platform.isIOS
                              ? Styles.inputBasicsIos
                              : Styles.inputBasicsAndroid.copyWith(
                              hintText: 'Calender',
                              contentPadding: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),

                              hintStyle:
                              const TextStyle(color: Colors.black45,fontSize: 14),
                              fillColor: dateController.text.isNotEmpty
                                  ? Colors.grey[300]
                                  : Colors.white,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                                borderSide: BorderSide(
                                  color: dateController.text.isNotEmpty
                                      ? Colors.black
                                      : Colors.grey,
                                  width: dateController.text.isNotEmpty
                                      ? 4
                                      : 2,
                                ),
                              )),
                          onChanged: (value) {},
                          readOnly: true,
                          onTap: () {
                            selectDate(context);
                          },
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        ElevatedButton(
                            style: Styles.iOSButtonStyle,
                            onPressed: () {
                              if (projectForm.currentState!.validate()) {
                                if (_mediaFiles.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        backgroundColor: Colors.red,
                                        content: Text(
                                          'Please provide at least one reference image',
                                          textAlign: TextAlign.center,
                                        )),
                                  );
                                  return;
                                }
                                if (_permitFiles.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        backgroundColor: Colors.red,
                                        content: Text(
                                          'Please provide at least one permit',
                                          textAlign: TextAlign.center,
                                        )),
                                  );
                                  return;
                                }

                                globals.apartmentSize = double.parse(size.text);
                                globals.startDate = dateController.text;
                                globals.description = about.text;
                                globals.mediaFiles = _mediaFiles;
                                globals.permitFiles = _permitFiles;
                                Navigator.pushNamed(context,
                                    '/orders/no-checkout/user-information');
                              }
                            },
                            child: Text(
                              Platform.isIOS ? 'Next' : 'Next'.toUpperCase(),
                              style: Platform.isAndroid
                                  ? Styles.androidButtonTextStyle
                                  : null,
                            )),
                        const SizedBox(
                          height: 30,
                        ),
                      ],
                    ))
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
