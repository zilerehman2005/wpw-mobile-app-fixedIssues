import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:wpw/Controllers/order_controller.dart';
import 'package:wpw/Controllers/package_controller.dart';
import 'package:wpw/styles.dart';
import 'package:path/path.dart' as path;

class OrderBloc extends StatefulWidget {
  final String reference;
  final String serviceName;
  final dynamic price;
  final String status;
  final int orderId;
  final String trackNumber;
  final String created_at;

  const OrderBloc({
    super.key,
    required this.reference,
    required this.serviceName,
    required this.price,
    required this.status,
    required this.orderId,
    required this.trackNumber,
    required this.created_at,
  });

  @override
  State<OrderBloc> createState() => _OrderBlocState();
}

class _OrderBlocState extends State<OrderBloc> {
  bool showSharebox = false;
  var priceFormatter = NumberFormat('#,##0.##', 'en_US');
  OrderController orderController = OrderController();

  // Form controllers
  final TextEditingController projectDescription = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final ExpansionTileController _controller = ExpansionTileController();
  final ImagePicker _picker = ImagePicker();
  List<File> _mediaFiles = [];
  bool _isExpanded = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    // Prefill project description from PackageController if available
    final packageController =
        Provider.of<PackageController>(context, listen: false);
    // projectDescription.text = packageController.projectDescription ?? '';
    projectDescription.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    projectDescription.dispose();
    super.dispose();
  }

  void toggleExpansion() {
    if (_controller!.isExpanded) {
      _controller?.collapse();
    }

    print('');
    // if (_controller.isExpanded) {
    //   print('hiiiiii');
    //   _controller.collapse();
    // } else {
    //   _controller.expand();
    // }
  }

  String formatDate(String inputDate) {
    try {
      final dateTime = DateTime.parse(inputDate);
      return DateFormat('dd/MM/yyyy').format(dateTime);
    } catch (e) {
      return inputDate;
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
      }
    }
  }

  Future<File> _saveFileLocally(File file) async {
    final directory = await getApplicationDocumentsDirectory();
    final newPath = '${directory.path}/${path.basename(file.path)}';
    return file.copy(newPath);
  }

  @override
  Widget build(BuildContext context) {
    final packageController = Provider.of<PackageController>(context);

    if (Platform.isIOS) {
      return Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/order-tracking', arguments: {
                'trackNumber': widget.trackNumber,
                'service': widget.serviceName,
                'reference': widget.reference,
                'createdAt': widget.created_at,
                'orderId': widget.orderId,
              });
            },
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Order No.',
                      style: TextStyle(fontSize: 16),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/order-tracking',
                            arguments: {
                              'trackNumber': widget.trackNumber,
                              'service': widget.serviceName,
                              'reference': widget.reference,
                              'createdAt': widget.created_at,
                              'orderId': widget.orderId,
                            });
                      },
                      child: Text(widget.reference,
                          style: const TextStyle(
                              fontSize: 16, fontFamily: 'SFProHeavy')),
                    )
                  ],
                ),

                const Divider(
                  color: Color(0xffe5e5e5),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Service',
                          style: TextStyle(fontSize: 12),
                        ),
                        Text(
                          widget.serviceName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'Price',
                          style: TextStyle(fontSize: 12),
                        ),
                        Text(
                          priceFormatter.format(widget.price),
                          style: TextStyle(fontWeight: FontWeight.bold),
                        )
                      ],
                    )
                  ],
                ),
                const SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Order date',
                          style: TextStyle(fontSize: 12),
                        ),
                        Text(
                          widget.created_at,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        )
                      ],
                    ),
                    Text(
                      widget.status.capitalize(),
                      style: TextStyle(
                          fontSize: 16,
                          color: widget.status != 'completed'
                              ? const Color(0xffF5A470)
                              : const Color(0xff65BCA4)),
                    )
                  ],
                ),
                // ExpansionTile(
                //   controller: _controller,
                //   backgroundColor: Colors.grey[200],
                //   shape: RoundedRectangleBorder(
                //     borderRadius: BorderRadius.circular(12.0), // Set your desired border radius
                //     side: BorderSide(color: Colors.transparent, width: 0), // Optional: Add border color and width
                //   ),
                //   tilePadding:
                //   EdgeInsets.zero, // <-- remove horizontal padding
                //
                //   title:_isExpanded?const SizedBox(height: 0,): Center(
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       mainAxisSize: MainAxisSize.max,
                //       crossAxisAlignment: CrossAxisAlignment.center,
                //       children: [
                //         const Icon(Icons.add),
                //         const SizedBox(width: 30,),
                //         Center(
                //           child: Text(
                //             'Provide additional info about the project',
                //             style: TextStyle(
                //               fontSize:
                //               MediaQuery.of(context).size.width *
                //                   0.03,
                //               fontWeight: FontWeight.bold,
                //               color: Colors.black,
                //             ),
                //             // maxLines: 2,
                //             softWrap: true, // Allow text to wrap
                //
                //             overflow: TextOverflow.visible,
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                //   onExpansionChanged: (bool isExpanded) {
                //     setState(() {
                //       _isExpanded = isExpanded; // Update the state variable
                //     });
                //     // Optional: Add logic based on expansion state
                //     print('ExpansionTile is ${isExpanded ? 'expanded' : 'collapsed'}');
                //   },
                //   trailing: const SizedBox.shrink(),
                //   children: [
                //     Form(
                //       key: _formKey,
                //       child: Padding(
                //         padding: const EdgeInsets.symmetric(
                //             horizontal: 16.0,vertical: 0),
                //         child: InkWell(
                //           highlightColor: Colors.transparent,
                //           enableFeedback: false,
                //           hoverColor: Colors.transparent,
                //
                //           onTap: (){
                //             FocusManager.instance.primaryFocus?.unfocus();
                //           },
                //           child: Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               const Center(
                //                 child: Text(
                //                   'Do you want to share with us \nsome additional information \nabout the project?',
                //                   style: TextStyle(
                //                       fontSize: 16,
                //                       fontWeight: FontWeight.bold),
                //                   textAlign: TextAlign
                //                       .center, // <- optional, but helps if text wraps
                //                 ),
                //               ),
                //               const SizedBox(height: 10),
                //               SizedBox(
                //                 height: 24,
                //                 child: const Text(
                //                   'Tell us more about the project',
                //                   style: TextStyle(fontSize: 12),
                //                 ),
                //               ),
                //               TextFormField(
                //                 controller: projectDescription,
                //                 decoration: Platform.isIOS
                //                     ? Styles.inputBasicsIos
                //                     : Styles.inputBasicsAndroid.copyWith(
                //                   contentPadding:
                //                   const EdgeInsets.symmetric(
                //                       horizontal: 10,
                //                       vertical: 10),
                //                   hintText:
                //                   'Write a short description of the project',
                //                   hintStyle: const TextStyle(
                //                       fontSize: 12,
                //                       color: Colors.black45),
                //                   fillColor: projectDescription
                //                       .text.isNotEmpty
                //                       ? Colors.grey[300]
                //                       : Colors.white,
                //                   enabledBorder: OutlineInputBorder(
                //                     borderRadius:
                //                     BorderRadius.circular(12.0),
                //                     borderSide: BorderSide(
                //                       color: projectDescription
                //                           .text.isNotEmpty
                //                           ? Colors.black
                //                           : Colors.black,
                //                       width: projectDescription
                //                           .text.isNotEmpty
                //                           ? 4
                //                           : 2,
                //                     ),
                //                   ),
                //                 ),
                //                 maxLines: null,
                //                 expands: false,
                //                 validator: (value) {
                //                   if (value == null || value.isEmpty) {
                //                     return 'Description is required';
                //                   }
                //                   return null;
                //                 },
                //               ),
                //               const SizedBox(height: 20),
                //               const Text(
                //                 'Share with us the images/video of the current situation',
                //                 style: TextStyle(
                //                   fontSize: 12,
                //                 ),
                //               ),
                //               const SizedBox(height: 10),
                //               Row(
                //                 // mainAxisAlignment:
                //                 //     MainAxisAlignment.spaceEvenly,
                //                 children: [
                //                   Container(
                //                     margin: const EdgeInsets.only(
                //                         right: 10), // ✅ margin-right: 10
                //
                //                     decoration: BoxDecoration(
                //                       color: Colors
                //                           .white, // ✅ White background
                //                       border: Border.all(
                //                           color: Colors.grey, width: 2),
                //                       borderRadius:
                //                       BorderRadius.circular(12),
                //                     ),
                //                     child: IconButton(
                //                       icon: const Icon(Icons.photo),
                //                       onPressed: () {
                //                         // Placeholder for image upload logic
                //                         _showMediaOptions(0);
                //                       },
                //                     ),
                //                   ),
                //                   Container(
                //                     decoration: BoxDecoration(
                //                       color: Colors
                //                           .white, // ✅ White background
                //                       border: Border.all(
                //                           color: Colors.grey, width: 2),
                //                       borderRadius:
                //                       BorderRadius.circular(12),
                //                     ),
                //                     child: IconButton(
                //                       icon: const Icon(Icons.upload),
                //                       onPressed: () {
                //                         _captureMedia(ImageSource.gallery, 0,
                //                             isVideo: false);
                //                       },
                //                     ),
                //                   ),
                //                 ],
                //               ),
                //               Container(
                //                 padding:    _mediaFiles.length>0? EdgeInsets.all(8):EdgeInsets.zero,
                //                 child: GridView.builder(
                //                   physics: const NeverScrollableScrollPhysics(),
                //                   shrinkWrap: true,
                //                   gridDelegate:
                //                   const SliverGridDelegateWithFixedCrossAxisCount(
                //                     crossAxisCount: 4, // 4 items per row
                //                     crossAxisSpacing: 8,
                //                     mainAxisSpacing: 8,
                //                     childAspectRatio: 1, // Square items
                //                   ),
                //                   itemCount: _mediaFiles.length,
                //                   itemBuilder: (context, index) {
                //                     File file = _mediaFiles[index];
                //                     return (file.path.endsWith('.mp4') ||
                //                         file.path.endsWith('.MOV'))
                //                         ? const Icon(Icons.videocam,
                //                         size: 40, color: Colors.blue)
                //                         : Image.file(file, fit: BoxFit.cover);
                //                   },
                //                 ),
                //               ),
                //               const SizedBox(height: 30),
                //               ElevatedButton(
                //                 style: Styles.iOSButtonStyle,
                //                 onPressed: () async{
                //                   if (_formKey.currentState!.validate()) {
                //                     setState(() => isLoading = true); // Show loading state
                //
                //                     bool success = await orderController.createAboutOrder(
                //                       orderId: widget.orderId.toString(),
                //                       description: projectDescription.text,
                //                       images: _mediaFiles,
                //                     );
                //
                //                     setState(() => isLoading = false); // Hide loading
                //
                //                     if (success) {
                //                       ScaffoldMessenger.of(context).showSnackBar(
                //                         const SnackBar(content: Text('Information saved')),
                //                       );
                //
                //                       setState(() {
                //                         _isExpanded = false;
                //                         _mediaFiles.clear(); // Clear uploaded files
                //                         projectDescription.clear(); // Clear the description field
                //                       });
                //
                //                       _controller.collapse(); // Collapse the accordion manually
                //                     } else {
                //                       ScaffoldMessenger.of(context).showSnackBar(
                //                         const SnackBar(content: Text('Failed to save information')),
                //                       );
                //                     }
                //
                //                     // packageController.setProjectDescription(projectDescription.text);
                //                     // setState(() {
                //                     //   _isExpanded =
                //                     //       false; // Collapse the accordion after submission
                //                     // }
                //                     //   toggleExpansion();
                //                     // );
                //                     // ScaffoldMessenger.of(context)
                //                     //     .showSnackBar(
                //                     //   const SnackBar(
                //                     //       content:
                //                     //           Text('Information saved')),
                //                     // );
                //                   }
                //                 },
                //                 child:isLoading
                //                     ? const SizedBox(
                //                   height: 16,
                //                   width: 16,
                //                   child: CircularProgressIndicator(
                //                     color: Colors.white,
                //                     strokeWidth: 2,
                //                   ),
                //                 )
                //                     :  Text(
                //                   Platform.isIOS ? 'Submit' : 'SUBMIT',
                //                   style: Platform.isAndroid
                //                       ? Styles.androidButtonTextStyle
                //                       : null,
                //                 ),
                //               ),
                //               const SizedBox(height: 30),
                //             ],
                //           ),
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
          const SizedBox(
            height: 30,
          )
        ],
      );
    } else {
      return Padding(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/order-tracking', arguments: {
                  'trackNumber': widget.trackNumber,
                  'service': widget.serviceName,
                  'reference': widget.reference,
                  'createdAt': widget.created_at,
                  'orderId': widget.orderId,
                });
              },
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: const Color(0xffD9D9D9),
                        borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Order No.',
                          style: Styles.policyParagraphStyle,
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/order-tracking',
                                arguments: {
                                  'trackNumber': widget.trackNumber,
                                  'service': widget.serviceName,
                                  'reference': widget.reference,
                                  'createdAt': widget.created_at,
                                  'orderId': widget.orderId,
                                });
                          },
                          child: Text(widget.reference,
                              style: const TextStyle(
                                  fontSize: 14, fontFamily: 'PoppinsBold')),
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 15,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Service',
                                  style: Styles.policyParagraphStyle
                                      .copyWith(color: Colors.grey),
                                ),
                                Text(
                                  widget.serviceName,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                )
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'Price',
                                  style: Styles.policyParagraphStyle
                                      .copyWith(color: Colors.grey),
                                ),
                                Text(
                                  priceFormatter.format(widget.price),
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                )
                              ],
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Order date',
                                  style: Styles.policyParagraphStyle
                                      .copyWith(color: Colors.grey),
                                ),
                                Text(
                                  formatDate(widget.created_at),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                )
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                              decoration: BoxDecoration(
                                  color: widget.status != 'completed'
                                      ? const Color(0xffF5A470)
                                      : const Color(0xff65BCA4),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Text(
                                widget.status.capitalize(),
                                style: const TextStyle(
                                    fontSize: 10, color: Colors.white),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        // ExpansionTile(
                        //   controller: _controller,
                        //   backgroundColor: Colors.grey[200],
                        //   shape: RoundedRectangleBorder(
                        //     borderRadius: BorderRadius.circular(12.0), // Set your desired border radius
                        //     side: BorderSide(color: Colors.transparent, width: 0), // Optional: Add border color and width
                        //   ),
                        //   tilePadding:
                        //       EdgeInsets.zero, // <-- remove horizontal padding
                        //
                        //   title:_isExpanded?const SizedBox(height: 0,): Row(
                        //     children: [
                        //       const Icon(Icons.add),
                        //       Expanded(
                        //           child: FittedBox(
                        //         fit: BoxFit.scaleDown,
                        //         child: Text(
                        //           'Provide additional info about the project',
                        //           style: TextStyle(
                        //             fontSize:
                        //                 MediaQuery.of(context).size.width *
                        //                     0.03,
                        //             fontWeight: FontWeight.bold,
                        //             color: Colors.black,
                        //           ),
                        //           // maxLines: 2,
                        //           softWrap: true, // Allow text to wrap
                        //
                        //           overflow: TextOverflow.visible,
                        //         ),
                        //       )),
                        //     ],
                        //   ),
                        //   onExpansionChanged: (bool isExpanded) {
                        //     setState(() {
                        //       _isExpanded = isExpanded; // Update the state variable
                        //     });
                        //     // Optional: Add logic based on expansion state
                        //     print('ExpansionTile is ${isExpanded ? 'expanded' : 'collapsed'}');
                        //   },
                        //   trailing: const SizedBox.shrink(),
                        //   children: [
                        //     Form(
                        //       key: _formKey,
                        //       child: Padding(
                        //         padding: const EdgeInsets.symmetric(
                        //             horizontal: 16.0,vertical: 0),
                        //         child: InkWell(
                        //           highlightColor: Colors.transparent,
                        //           enableFeedback: false,
                        //           hoverColor: Colors.transparent,
                        //
                        //           onTap: (){
                        //             FocusManager.instance.primaryFocus?.unfocus();
                        //           },
                        //           child: Column(
                        //             crossAxisAlignment: CrossAxisAlignment.start,
                        //             children: [
                        //               const Center(
                        //                 child: Text(
                        //                   'Do you want to share with us \nsome additional information \nabout the project?',
                        //                   style: TextStyle(
                        //                       fontSize: 16,
                        //                       fontWeight: FontWeight.bold),
                        //                   textAlign: TextAlign
                        //                       .center, // <- optional, but helps if text wraps
                        //                 ),
                        //               ),
                        //               const SizedBox(height: 10),
                        //               SizedBox(
                        //                 height: 24,
                        //                 child: const Text(
                        //                   'Tell us more about the project',
                        //                   style: TextStyle(fontSize: 12),
                        //                 ),
                        //               ),
                        //               TextFormField(
                        //                 controller: projectDescription,
                        //                 decoration: Platform.isIOS
                        //                     ? Styles.inputBasicsIos
                        //                     : Styles.inputBasicsAndroid.copyWith(
                        //                         contentPadding:
                        //                             const EdgeInsets.symmetric(
                        //                                 horizontal: 10,
                        //                                 vertical: 10),
                        //                         hintText:
                        //                             'Write a short description of the project',
                        //                         hintStyle: const TextStyle(
                        //                             fontSize: 12,
                        //                             color: Colors.black45),
                        //                         fillColor: projectDescription
                        //                                 .text.isNotEmpty
                        //                             ? Colors.grey[300]
                        //                             : Colors.white,
                        //                         enabledBorder: OutlineInputBorder(
                        //                           borderRadius:
                        //                               BorderRadius.circular(12.0),
                        //                           borderSide: BorderSide(
                        //                             color: projectDescription
                        //                                     .text.isNotEmpty
                        //                                 ? Colors.black
                        //                                 : Colors.black,
                        //                             width: projectDescription
                        //                                     .text.isNotEmpty
                        //                                 ? 4
                        //                                 : 2,
                        //                           ),
                        //                         ),
                        //                       ),
                        //                 maxLines: null,
                        //                 expands: false,
                        //                 validator: (value) {
                        //                   if (value == null || value.isEmpty) {
                        //                     return 'Description is required';
                        //                   }
                        //                   return null;
                        //                 },
                        //               ),
                        //               const SizedBox(height: 20),
                        //               const Text(
                        //                 'Share with us the images/video of the current situation',
                        //                 style: TextStyle(
                        //                   fontSize: 12,
                        //                 ),
                        //               ),
                        //               const SizedBox(height: 10),
                        //               Row(
                        //                 // mainAxisAlignment:
                        //                 //     MainAxisAlignment.spaceEvenly,
                        //                 children: [
                        //                   Container(
                        //                     margin: const EdgeInsets.only(
                        //                         right: 10), // ✅ margin-right: 10
                        //
                        //                     decoration: BoxDecoration(
                        //                       color: Colors
                        //                           .white, // ✅ White background
                        //                       border: Border.all(
                        //                           color: Colors.grey, width: 2),
                        //                       borderRadius:
                        //                           BorderRadius.circular(12),
                        //                     ),
                        //                     child: IconButton(
                        //                       icon: const Icon(Icons.photo),
                        //                       onPressed: () {
                        //                         // Placeholder for image upload logic
                        //                         _showMediaOptions(0);
                        //                       },
                        //                     ),
                        //                   ),
                        //                   Container(
                        //                     decoration: BoxDecoration(
                        //                       color: Colors
                        //                           .white, // ✅ White background
                        //                       border: Border.all(
                        //                           color: Colors.grey, width: 2),
                        //                       borderRadius:
                        //                           BorderRadius.circular(12),
                        //                     ),
                        //                     child: IconButton(
                        //                       icon: const Icon(Icons.upload),
                        //                       onPressed: () {
                        //                         _captureMedia(ImageSource.gallery, 0,
                        //                             isVideo: false);
                        //                       },
                        //                     ),
                        //                   ),
                        //                 ],
                        //               ),
                        //               Container(
                        //                 padding:    _mediaFiles.length>0? EdgeInsets.all(8):EdgeInsets.zero,
                        //                 child: GridView.builder(
                        //                   physics: const NeverScrollableScrollPhysics(),
                        //                   shrinkWrap: true,
                        //                   gridDelegate:
                        //                   const SliverGridDelegateWithFixedCrossAxisCount(
                        //                     crossAxisCount: 4, // 4 items per row
                        //                     crossAxisSpacing: 8,
                        //                     mainAxisSpacing: 8,
                        //                     childAspectRatio: 1, // Square items
                        //                   ),
                        //                   itemCount: _mediaFiles.length,
                        //                   itemBuilder: (context, index) {
                        //                     File file = _mediaFiles[index];
                        //                     return (file.path.endsWith('.mp4') ||
                        //                         file.path.endsWith('.MOV'))
                        //                         ? const Icon(Icons.videocam,
                        //                         size: 40, color: Colors.blue)
                        //                         : Image.file(file, fit: BoxFit.cover);
                        //                   },
                        //                 ),
                        //               ),
                        //               const SizedBox(height: 30),
                        //               ElevatedButton(
                        //                 style: Styles.iOSButtonStyle,
                        //                 onPressed: () async{
                        //                   if (_formKey.currentState!.validate()) {
                        //                     setState(() => isLoading = true); // Show loading state
                        //
                        //                     bool success = await orderController.createAboutOrder(
                        //                       orderId: widget.orderId.toString(),
                        //                       description: projectDescription.text,
                        //                       images: _mediaFiles,
                        //                     );
                        //
                        //                     setState(() => isLoading = false); // Hide loading
                        //
                        //                     if (success) {
                        //                       ScaffoldMessenger.of(context).showSnackBar(
                        //                         const SnackBar(content: Text('Information saved')),
                        //                       );
                        //
                        //                       setState(() {
                        //                         _isExpanded = false;
                        //                         _mediaFiles.clear(); // Clear uploaded files
                        //                         projectDescription.clear(); // Clear the description field
                        //                       });
                        //
                        //                       _controller.collapse(); // Collapse the accordion manually
                        //                     } else {
                        //                       ScaffoldMessenger.of(context).showSnackBar(
                        //                         const SnackBar(content: Text('Failed to save information')),
                        //                       );
                        //                     }
                        //
                        //                     // packageController.setProjectDescription(projectDescription.text);
                        //                     // setState(() {
                        //                     //   _isExpanded =
                        //                     //       false; // Collapse the accordion after submission
                        //                     // }
                        //                     //   toggleExpansion();
                        //                     // );
                        //                     // ScaffoldMessenger.of(context)
                        //                     //     .showSnackBar(
                        //                     //   const SnackBar(
                        //                     //       content:
                        //                     //           Text('Information saved')),
                        //                     // );
                        //                   }
                        //                 },
                        //                 child:isLoading
                        //                     ? const SizedBox(
                        //                   height: 16,
                        //                   width: 16,
                        //                   child: CircularProgressIndicator(
                        //                     color: Colors.white,
                        //                     strokeWidth: 2,
                        //                   ),
                        //                 )
                        //                     :  Text(
                        //                   Platform.isIOS ? 'Submit' : 'SUBMIT',
                        //                   style: Platform.isAndroid
                        //                       ? Styles.androidButtonTextStyle
                        //                       : null,
                        //                 ),
                        //               ),
                        //               const SizedBox(height: 30),
                        //             ],
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            )
          ],
        ),
      );
    }
  }
}

extension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${this.substring(1)}";
  }
}
