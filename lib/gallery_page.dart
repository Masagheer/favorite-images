import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class MyGalleryPage extends StatefulWidget {
  const MyGalleryPage({super.key});

  @override
  State<MyGalleryPage> createState() => _MyGalleryPageState();
}

class _MyGalleryPageState extends State<MyGalleryPage> {
  final ImagePicker _picker = ImagePicker();
  List<String> _imagePaths = [];

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  // Copy image to permanent storage and return new path
  Future<String> _saveImagePermanently(XFile pickedImage) async {
    final directory = await getApplicationDocumentsDirectory();
    final fileName = path.basename(pickedImage.path);
    final savedImage = await File(pickedImage.path).copy('${directory.path}/$fileName');
    return savedImage.path;
  }

  // Load previously saved images
  Future<void> _loadImages() async {
    final directory = await getApplicationDocumentsDirectory();
    final List<FileSystemEntity> files = directory
        .listSync()
        .where((file) => file.path.toLowerCase().endsWith('.jpg') || 
                         file.path.toLowerCase().endsWith('.png') ||
                         file.path.toLowerCase().endsWith('.jpeg'))
        .toList();
    
    setState(() {
      _imagePaths = files.map((file) => file.path).toList();
    });
  }

  Future<void> _pickFromCamera() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      final permanentPath = await _saveImagePermanently(photo);
      setState(() {
        _imagePaths.insert(0, permanentPath);
      });
    }
  }

  Future<void> _pickFromGallery() async {
    final List<XFile>? images = await _picker.pickMultiImage();
    if (images != null && images.isNotEmpty) {
      for (var image in images) {
        final permanentPath = await _saveImagePermanently(image);
        setState(() {
          _imagePaths.insert(0, permanentPath);
        });
      }
    }
  }

  void _onAddPressed() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Take a photo'),
                onTap: () {
                  Navigator.pop(context);
                  _pickFromCamera();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Choose from gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickFromGallery();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Gallery",
          style: GoogleFonts.playfairDisplay(
            fontSize: 20,
            color: const Color.fromARGB(255, 2, 2, 2),
          ),
        ),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: _onAddPressed,
            icon: const Icon(Icons.add),
            color: const Color.fromARGB(255, 2, 2, 2),
          ),
        ],
      ),
      body: Column(
        children: [
          // Decorative bar (add height)
          Container(
            height: 4,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 236, 236, 236),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Text(
                  "Start Saving Now",
                  style: GoogleFonts.playfairDisplay(
                    color: const Color.fromARGB(255, 2, 2, 2),
                    fontSize: 20,
                  ),
                ),
                const Spacer(),
                Text(
                  '${_imagePaths.length} photos',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // GridView for images
          Expanded(
            child: _imagePaths.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.image_outlined,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "No photos yet",
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Photos you take or add will appear here",
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: _imagePaths.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.8, // Square images
                    ),
                    itemBuilder: (context, index) {
                      final image = _imagePaths[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FullScreenImage(imagePath: _imagePaths[index]),
                            ),
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Stack(
                            children: [
                              Image.file(
                                File(_imagePaths[index]),
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                              ),
                              // ... your delete button stays the same
                            ],
                          ),
                        ),
                      );
                    },

                  ),
          ),
        ],
      ),
    );
  }
}

class FullScreenImage extends StatelessWidget {
  final String imagePath;
  
  const FullScreenImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black54,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: InteractiveViewer(
          panEnabled: true,
          boundaryMargin: const EdgeInsets.all(0),
          minScale: 0.3,          // Start smaller for more zoom room
          maxScale: 5.0,          // Allow more zoom
          child: SizedBox(
            height: MediaQuery.of(context).size.height,  // Take almost full height
            width: MediaQuery.of(context).size.width,    // Take almost full width
            child: Image.file(
              File(imagePath),
              fit: BoxFit.contain,     // CHANGED: Fill the space (crops edges)
            ),
          ),
        ),
      ),
    );
  }
}
