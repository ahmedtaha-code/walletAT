import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gal/gal.dart';
import 'package:photo_view/photo_view.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/theme/extension.dart';

class ImageCategory extends StatefulWidget {
  final String imageUrl;
  const ImageCategory(this.imageUrl, {super.key});

  @override
  State<ImageCategory> createState() => _ImageCategoryState();
}

class _ImageCategoryState extends State<ImageCategory> {
  double _dragOffsetY = 0.0;
  double _backgroundOpacity = 1.0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xf0000000,
      ).withValues(alpha: _backgroundOpacity),
      body: GestureDetector(
        onVerticalDragUpdate: (details) {
          setState(() {
            _dragOffsetY += details.delta.dy;
            _backgroundOpacity = (1 - (_dragOffsetY.abs() / 400)).clamp(
              0.1,
              1.0,
            );
          });
        },
        onVerticalDragEnd: (details) {
          if (_dragOffsetY.abs() > 120) {
            Navigator.pop(context);
          } else {
            setState(() {
              _dragOffsetY = 0.0;
              _backgroundOpacity = 1.0;
            });
          }
        },
        child: Stack(
          children: [
            Positioned.fill(
              child: Transform.translate(
                offset: Offset(0, _dragOffsetY),
                child: PhotoView(
                  minScale: PhotoViewComputedScale.contained,
                  maxScale: PhotoViewComputedScale.covered * 2,
                  imageProvider: FileImage(File(widget.imageUrl)),
                  heroAttributes: const PhotoViewHeroAttributes(
                    tag: 'imageHeroTag',
                  ),
                  backgroundDecoration: const BoxDecoration(
                    color: Colors.transparent,
                  ),
                ),
              ),
            ),

            // زر الإغلاق العلوي
            Positioned(
              top: 30,
              right: 20,
              child: IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xff2c2c2c).withValues(
                    alpha: (0.8 * _backgroundOpacity).clamp(0.0, 1.0),
                  ),
                  foregroundColor: const Color(0xffffffff),
                  shape: const CircleBorder(),
                ),
                onPressed: () async {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return SimpleDialog(
                        children: [
                          Column(
                            children: [
                              InkWell(
                                onTap: () async {
                                  try {
                                    if (widget.imageUrl.isNotEmpty &&
                                        await File(widget.imageUrl).exists()) {
                                      await Gal.putImage(widget.imageUrl);
                                      //-----------------------------------
                                      if (!context.mounted) return;
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: const Text(
                                            "Image saved to gallery successfully 📱",
                                          ),
                                          backgroundColor: const Color(
                                            0xff393939,
                                          ),
                                          duration: const Duration(seconds: 2),
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    if (context.mounted) {
                                      messengerBar(
                                        context,
                                        "Error : $e",
                                        Icons.error,
                                        3,
                                      );
                                    }
                                  }
                                  if (!context.mounted) return;
                                  Navigator.pop(context);
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(15),
                                  width: double.infinity,
                                  child: Text(
                                    "Save To gallery",
                                    style: context.exbodySmall,
                                  ),
                                ),
                              ),

                              InkWell(
                                onTap: () {},
                                child: Container(
                                  padding: const EdgeInsets.all(15),
                                  width: double.infinity,
                                  child: Text(
                                    "Comming Soon",
                                    style: context.exbodySmall,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
                icon: const Icon(Icons.more_horiz),
              ),
            ),
            Positioned(
              top: 30,
              left: 20,
              child: IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xff2c2c2c).withValues(
                    alpha: (0.8 * _backgroundOpacity).clamp(0.0, 1.0),
                  ),
                  foregroundColor: const Color(0xffffffff),
                  shape: const CircleBorder(),
                ),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
