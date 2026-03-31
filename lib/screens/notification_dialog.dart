import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NotificationDialog extends StatefulWidget {
  @override
  _NotificationDialogState createState() => _NotificationDialogState();
}

class _NotificationDialogState extends State<NotificationDialog> {
  List<bool> toggles = [true, true, true, false];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: 375,
              height: 380,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              padding: EdgeInsets.only(top: 20, left: 17, right: 17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          'Notification',
                          style: TextStyle(
                            fontFamily: 'Public Sans',
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Container(
                            width: 30,
                            height: 30,
                            alignment: Alignment.center,
                            child: Icon(Icons.close, size: 20),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 20),
                  buildToggleButton('Push Notifications', 0),
                  SizedBox(height: 10),
                  buildToggleButton('Offers', 1),
                  SizedBox(height: 10),
                  buildToggleButton('Expiring Points', 2),
                  SizedBox(height: 10),
                  buildToggleButton('Leave a Review', 3),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildToggleButton(String text, int index) {
    return Container(
      width: 341,
      height: 60,
      padding: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(13.66),
        border: Border.all(
          color: Color(0x0F000000), // #0000000F
          width: 0.76,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: Colors.black,
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                toggles[index] = !toggles[index];
              });
            },
            child: Image.asset(
              toggles[index]
                  ? 'assets/on.png'
                  : 'assets/off.png',
              width: 40,
              height: 23,
            ),
          ),
        ],
      ),
    );
  }
}