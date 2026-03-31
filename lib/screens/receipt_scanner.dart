import 'dart:ui';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/receipt_scanner_controller.dart';

class ReceiptScannerScreen extends StatelessWidget {
  final ReceiptScannerController c = Get.put(ReceiptScannerController());

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: c.initCamera(),
      builder: (context, snapshot) {
        if (!snapshot.hasData && !c.isProcessing.value && c.controller?.value.isInitialized != true) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(child: CircularProgressIndicator(color: Colors.white)),
          );
        }

        return Obx(
              () => Scaffold(
            body: Stack(
              children: [
                Positioned.fill(child: CameraPreview(c.controller!)),
                Positioned(
                  top: 60,
                  left: 20,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Image.asset('assets/receipt-arrow.png', width: 42, height: 42),
                  ),
                ),
                Positioned(
                  top: 60,
                  right: 20,
                  child: GestureDetector(
                    onTap: c.toggleFlash,
                    child: Image.asset('assets/flash.png', width: 42, height: 42),
                  ),
                ),
                Positioned(
                  top: 163,
                  left: 44,
                  child: Image.asset(
                    'assets/scanner.png',
                    width: 287.5,
                    height: 478,
                    fit: BoxFit.fill,
                  ),
                ),
                Positioned(
                  top: 665,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    color: Colors.black,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              onTap: c.uploadAndProcess,
                              child: Container(
                                width: 41,
                                height: 41,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(48),
                                  border: Border.all(width: 1.5, color: Colors.white),
                                ),
                                child: Image.asset('assets/upload.png'),
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text('Upload',
                                style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 14,
                                    color: Colors.white)),
                          ],
                        ),
                        GestureDetector(
                          onTap: c.isProcessing.value ? null : c.captureAndProcess,
                          child: Container(
                            margin: const EdgeInsets.only(top: 10),
                            width: 81,
                            height: 81,
                            child: Image.asset('assets/capture.png'),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              onTap: () => _showHelpDialog(context),
                              child: Image.asset('assets/help.png', width: 22.5, height: 22.5),
                            ),
                            const SizedBox(height: 4),
                            const Text('Help',
                                style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 8,
                                    color: Colors.white)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                if (c.isProcessing.value)
                  Positioned.fill(
                    child: Container(
                      color: Colors.black54,
                      child: const Center(child: CircularProgressIndicator(color: Colors.white)),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showHelpDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
          child: Container(
            height: 281,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 20,
                  left: 321,
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const SizedBox(
                      width: 30,
                      height: 30,
                      child: Icon(Icons.close, size: 24),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 24),
                      const Center(
                        child: Text(
                          'Information',
                          style: TextStyle(
                            fontFamily: 'Public Sans',
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                            height: 1.0,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Snap it like a pro! Make sure your receipt photo captures the essentials: store name, items, prices, total, and date. Keep it sharp by using good lighting and a steady hand—blurry photos are a no-go!",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Color(0x80000000),
                          height: 1.25,
                          letterSpacing: -0.01,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Let’s make every point count!",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Colors.black,
                            height: 2,
                            letterSpacing: -0.01,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: 280,
                        height: 54,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF141414),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text(
                            'Okay',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}