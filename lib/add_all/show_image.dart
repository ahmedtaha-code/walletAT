import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';

class ShowImage extends StatefulWidget {
  const ShowImage({super.key});

  @override
  State<ShowImage> createState() => _ShowImageState();
}

class _ShowImageState extends State<ShowImage> {
  List<File> _images = [];
  bool _isLoading = false;

  Future<void> _loadCacheImages() async {
    setState(() {
      _isLoading = true;
    });
    try {
      // Directory cacheDir =
      //     await getTemporaryDirectory(); //-----------------------------كاش
      //---
      Directory cacheDir =
          await getApplicationDocumentsDirectory(); //------------------------------دائم
      //--
      if (await cacheDir.exists()) {
        List<FileSystemEntity> files = cacheDir.listSync(recursive: false);
        List<File> loadedImages = [];

        for (var entity in files) {
          if (entity is File) {
            String fileName = entity.path.split('/').last;
            if (fileName.endsWith('.jpg') ||
                fileName.endsWith('.png') ||
                fileName.startsWith('scaled_')) {
              loadedImages.add(entity);
            }
          }
        }

        setState(() {
          _images = loadedImages;
        });
      }
    } catch (e) {
      if (mounted) {
        messengerBar(context, "Error : $e", Icons.error, 3);
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadCacheImages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cache folder images'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadCacheImages,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _images.isEmpty
          ? const Center(child: Text('No images are currently in the cache'))
          : GridView.builder(
              padding: const EdgeInsets.all(8.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: _images.length,
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.file(
                    _images[index],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFFBDBDBD),
                        child: const Icon(Icons.error, color: Colors.red),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
