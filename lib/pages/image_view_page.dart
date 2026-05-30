import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../models/pics_model.dart';

class ImageViewPage extends StatefulWidget {
  final List<PicsModel> photos;
  final int initialIndex;

  const ImageViewPage({
    super.key,
    required this.photos,
    required this.initialIndex,
  });

  @override
  State<ImageViewPage> createState() =>
      _ImageViewPageState();
}

class _ImageViewPageState
    extends State<ImageViewPage> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
  }

  void nextImage() {
    if (currentIndex <
        widget.photos.length - 1) {
      setState(() {
        currentIndex++;
      });
    }
  }

  void previousImage() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentPhoto =
        widget.photos[currentIndex];

    return Scaffold(
      backgroundColor: const Color(
        0xFF111111,
      ),
      body: Stack(
        children: [
          Center(
            child: Container(
              width: 85.w,
              height: 70.h,
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(30),
              ),
              child: ClipRRect(
                borderRadius:
                    BorderRadius.circular(30),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    InteractiveViewer(
                      minScale: 1,
                      maxScale: 5,
                      child: Image.network(
                        currentPhoto.downloadUrl,
                        fit: BoxFit.cover,
                      ),
                    ),

                    Container(
                      decoration:
                          const BoxDecoration(
                        gradient:
                            LinearGradient(
                          begin: Alignment
                              .bottomCenter,
                          end: Alignment.center,
                          colors: [
                            Colors.black54,
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      left: 4.w,
                      right: 4.w,
                      bottom: 3.h,
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: 1.5.h,
                        ),
                        decoration:
                            BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(
                            35,
                          ),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 3.5.w,
                              backgroundColor:
                                  Colors.black,
                              child: Icon(
                                Icons.person,
                                color:
                                    Colors.white,
                                size: 4.w,
                              ),
                            ),
                            SizedBox(
                              width: 3.w,
                            ),
                            Expanded(
                              child: Column(
                                mainAxisSize:
                                    MainAxisSize
                                        .min,
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,
                                children: [
                                  Text(
                                    currentPhoto
                                        .author,
                                    style:
                                        TextStyle(
                                      fontWeight:
                                          FontWeight
                                              .bold,
                                      fontSize:
                                          13.sp,
                                    ),
                                  ),
                                  Text(
                                    "@photographer",
                                    style:
                                        TextStyle(
                                      color:
                                          Colors.grey,
                                      fontSize:
                                          11.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: 5.h,
            left: 3.w,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.close,
                color: Colors.white,
              ),
            ),
          ),

          Positioned(
            left: 2.w,
            top: 0,
            bottom: 0,
            child: Center(
              child: GestureDetector(
                onTap: previousImage,
                child: Container(
                  padding:
                      const EdgeInsets.all(
                    12,
                  ),
                  decoration:
                      BoxDecoration(
                    color: Colors.black54,
                    shape:
                        BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.chevron_left,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            right: 2.w,
            top: 0,
            bottom: 0,
            child: Center(
              child: GestureDetector(
                onTap: nextImage,
                child: Container(
                  padding:
                      const EdgeInsets.all(
                    12,
                  ),
                  decoration:
                      BoxDecoration(
                    color: Colors.black54,
                    shape:
                        BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.chevron_right,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}