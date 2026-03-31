import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class ReceiptScannerController extends GetxController {
  CameraController? controller;
  List<CameraDescription>? cameras;
  var flashMode = FlashMode.off.obs;
  var isProcessing = false.obs;

  Future<void> initCamera() async {
    cameras = await availableCameras();
    controller = CameraController(cameras!.first, ResolutionPreset.high);
    await controller!.initialize();
    await controller!.setFlashMode(flashMode.value);
    update();
  }

  void toggleFlash() async {
    flashMode.value =
    (flashMode.value == FlashMode.off) ? FlashMode.torch : FlashMode.off;
    await controller?.setFlashMode(flashMode.value);
    update();
  }

  Future<void> captureAndProcess() async {
    if (controller == null || !controller!.value.isInitialized) return;
    final imageFile = await controller!.takePicture();
    await processImage(File(imageFile.path));
  }

  Future<void> uploadAndProcess() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      await processImage(File(image.path));
    }
  }

  Future<void> processImage(File imageFile) async {
    isProcessing.value = true;
    final inputImage = InputImage.fromFile(imageFile);
    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    final result = await recognizer.processImage(inputImage);
    await recognizer.close();
    isProcessing.value = false;
    showResultBottomSheet(Get.context!, result.text);
  }

  void showResultBottomSheet(BuildContext context, String text) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        height: 300,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Extracted Text', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            Expanded(child: SingleChildScrollView(child: Text(text))),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Close'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onClose() {
    controller?.dispose();
    super.onClose();
  }
}
