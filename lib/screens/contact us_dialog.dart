import 'package:flutter/material.dart';

class ContactUsDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      child: Stack(
        children: [
          Container(
            width: 375,
            height: 667,
            margin: const EdgeInsets.only(top: 145),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    const Center(
                      child: Text(
                        'Contact Us',
                        style: TextStyle(
                          fontFamily: 'Public Sans',
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                          height: 1.0,
                          letterSpacing: 0,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    _buildLabeledField('Your Name'),
                    const SizedBox(height: 16),
                    _buildLabeledField('Email Address'),
                    const SizedBox(height: 16),
                    _buildLabeledField('Phone Number'),
                    const SizedBox(height: 16),
                    _buildLabeledField('Your Message', isLarge: true),
                    const SizedBox(height: 30),
                    Center(
                      child: SizedBox(
                        width: 280,
                        height: 54,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF141414),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            'Submit',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Colors.white,
                              height: 1.0,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 150,
            right: 18,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const SizedBox(
                width: 30,
                height: 30,
                child: Icon(Icons.close, size: 30),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabeledField(String label, {bool isLarge = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
            fontSize: 16,
            height: 1.0,
            letterSpacing: 0,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 343,
          height: isLarge ? 165 : 60,
          decoration: BoxDecoration(
            color: Color(0xFFF7F7F7),
            borderRadius: BorderRadius.circular(13.66),
            border: Border.all(
              color: Color(0x0F000000),
              width: 0.76,
            ),
          ),
          child: TextField(
            maxLines: isLarge ? null : 1,
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }
}
