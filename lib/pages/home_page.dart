import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../models/pics_model.dart';
import '../providers/pics_provider.dart';
import 'photos_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<PicsProvider>().fetchPhotos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Consumer<PicsProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final pics = provider.photos;

          if (pics.isEmpty) {
            return const Center(
              child: Text("No Photos Found"),
            );
          }

          final uniqueAuthors = <String, PicsModel>{};

          for (var pic in pics) {
            uniqueAuthors.putIfAbsent(
              pic.author,
              () => pic,
            );
          }

          final authors = uniqueAuthors.values.toList();

          return Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.only(
                  top: 6.h,
                  left: 5.w,
                  right: 5.w,
                  bottom: 3.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(
                        0.18,
                      ),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(
                        begin: 0,
                        end: 1,
                      ),
                      duration:
                          const Duration(milliseconds: 1200),
                      builder:
                          (context, value, child) {
                        return Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(
                              0,
                              20 * (1 - value),
                            ),
                            child: child,
                          ),
                        );
                      },
                      child: Text(
                        "Picsum Gallery",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 23.sp,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),

                    SizedBox(height: 0.5.h),

                    Text(
                      "Explore beautiful photographs",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 15.sp,
                      ),
                    ),

                    SizedBox(height: 2.h),

                    Container(
                      padding:
                          EdgeInsets.symmetric(
                        horizontal: 4.w,
                        vertical: 1.2.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                        border: Border.all(
                          color:
                              Colors.grey.shade300,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons
                                .photo_library_outlined,
                            color: Colors.black,
                          ),
                          SizedBox(width: 3.w),
                          Text(
                            "${authors.length} Photographers",
                            style:
                                const TextStyle(
                              color: Colors.black,
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.all(4.w),
                  itemCount: authors.length,
                  itemBuilder:
                      (context, index) {
                    final pic = authors[index];

                    return Container(
                      margin: EdgeInsets.only(
                        bottom: 2.h,
                      ),
                      height: 32.h,
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(
                          25,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black
                                .withOpacity(
                              0.20,
                            ),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius:
                            BorderRadius.circular(
                          25,
                        ),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.network(
                              pic.downloadUrl,
                              fit: BoxFit.cover,
                            ),

                            Container(
                              decoration:
                                  const BoxDecoration(
                                gradient:
                                    LinearGradient(
                                  begin: Alignment
                                      .bottomCenter,
                                  end: Alignment
                                      .topCenter,
                                  colors: [
                                    Colors.black87,
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),

                            Positioned(
                              left: 4.w,
                              right: 4.w,
                              bottom: 2.h,
                              child: Container(
                                padding:
                                    EdgeInsets.symmetric(
                                  horizontal:
                                      4.w,
                                  vertical:
                                      1.2.h,
                                ),
                                decoration:
                                    BoxDecoration(
                                  color: Colors.white
                                      .withOpacity(
                                    0.30,
                                  ),
                                  borderRadius:
                                      BorderRadius.circular(
                                    40,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor:
                                          Colors.grey
                                              .shade200,
                                      child:
                                          const Icon(
                                        Icons
                                            .person,
                                        color: Colors
                                            .black,
                                      ),
                                    ),

                                    SizedBox(
                                      width: 3.w,
                                    ),

                                    Expanded(
                                      child: Text(
                                        pic.author,
                                        maxLines:
                                            1,
                                        overflow:
                                            TextOverflow
                                                .ellipsis,
                                        style:
                                            TextStyle(
                                          color:
                                              Colors
                                                  .white,
                                          fontSize:
                                              15.sp,
                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),
                                    ),

                                    Container(
                                      decoration:
                                          const BoxDecoration(
                                        color:
                                            Colors.black,
                                        shape:
                                            BoxShape
                                                .circle,
                                      ),
                                      child:
                                          IconButton(
                                        icon:
                                            const Icon(
                                          Icons
                                              .arrow_forward_rounded,
                                          color:
                                              Colors.white,
                                        ),
                                        onPressed:
                                            () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder:
                                                  (_) =>
                                                      PhotosPage(
                                                author:
                                                    pic.author,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}