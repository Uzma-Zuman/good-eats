import 'package:flutter/material.dart';

import '../widgets/toggle_button.dart';

class AccountDetailsScreen extends StatefulWidget {
  const AccountDetailsScreen({Key? key}) : super(key: key);

  @override
  State<AccountDetailsScreen> createState() => _AccountDetailsScreenState();
}

class _AccountDetailsScreenState extends State<AccountDetailsScreen> {
  bool isAccountDetails = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF1E00),
      body: Column(
        children: [
          Container(
            color: const Color(0xFFFF1E00),
            padding: const EdgeInsets.only(top: 52, left: 16, right: 16),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Image.asset(
                          'assets/arrow.png', width: 42, height: 42),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const Spacer(),
                    const Text(
                      'Account Details',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 22,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(flex: 2),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ToggleSwitch(
                      options: ['My Referrals', 'Invite Friends'],
                      selectedOption: isAccountDetails ? 'My Referrals' : 'Invite Friends',
                      onToggle: (value) {
                        setState(() {
                          isAccountDetails = value == 'My Referrals';
                        });
                      },
                    ),

                    const SizedBox(height: 12),
                    isAccountDetails
                        ? Column(
                      children: [
                        buildCard(
                          title: 'Moe Croissant',
                          showIcon: true,
                          leftDate: '01/16/2025',
                          rightDate: '01/17/2025',
                        ),
                        const SizedBox(height: 12),
                        buildCard(
                          title: 'Moit Incredible',
                          showIcon: false,
                          leftDate: '01/16/2025',
                          rightDate: 'Nudge',
                          isNudge: true,
                        ),
                        const SizedBox(height: 12),
                        buildCard(
                          title: 'Eugene Yackle',
                          showIcon: true,
                          leftDate: '02/16/2025',
                          rightDate: '02/19/2025',
                        ),
                      ],
                    )
                        : buildInviteFriendsSection(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }




  Widget buildCard({
    required String title,
    required bool showIcon,
    required String leftDate,
    required String rightDate,
    bool isNudge = false,
  }) {
    return Container(
      width: 343,
      height: 121.42,
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(13.82),
        border: Border.all(
          width: 0.77,
          color: const Color(0x1A000000),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 14,
            left: 16,
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: 'Public Sans',
                fontWeight: FontWeight.w600,
                fontSize: 14.02,
                height: 1.0,
                color: Colors.black,
              ),
            ),
          ),
          if (showIcon)
            Positioned(
              top: 10,
              right: 16,
              child: Container(
                width: 38,
                height: 22,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/icon star.png', width: 12, height: 12),
                    const SizedBox(width: 2),
                    const Text(
                      '50',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 10,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Positioned(
            top: 40,
            left: 15,
            right: 15,
            child: Container(
              width: 313,
              height: 66,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13.82),
                border: Border.all(width: 0.77, color: const Color(0x1A000000)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          const Text(
                            'Entered Code',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: 12.01,
                              color: Color(0x80000000),
                            ),
                          ),
                          const SizedBox(height: 0.1),
                          Text(
                            leftDate,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500,
                              fontSize: 12.84,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ), const SizedBox(width: 56),
                    Container(
                      width: 1,
                      height: 50.5,
                      color: const Color(0x4D000000), // #00000030
                    ),

                    const SizedBox(width: 46),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          const Text(
                            'First Scan',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                              fontSize: 12.01,
                              color: Color(0x80000000),
                            ),
                          ),
                          const SizedBox(height: 0.1),
                          Text(
                            rightDate,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500,
                              fontSize: 12.84,
                              color: isNudge ? const Color(0xFFFE361C) : Colors
                                  .black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildInviteFriendsSection() {
    return Center(
      child: Container(
        width: 343,
        height: 555,
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F7),
          borderRadius: BorderRadius.circular(13.82),
          border: Border.all(
              width: 0.77, color: const Color(0x1A000000)), // #0000000F
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          children: [
            const Text(
              'Refer a friend! Get 50 points!',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'Refer a friend and earn points when\n they scan their first receipt!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: Colors.black.withOpacity(0.5),
              ),
            ), const SizedBox(height: 12), Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/link-icon.png', width: 50, height: 48),
                const SizedBox(width: 8),
                const Flexible(
                  child: Text(
                    'https://yourlink/goodeats.com',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Colors.black,
                      height: 1.0,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: 313,
              height: 370,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13.82),
                border: Border.all(width: 0.77, color: const Color(0x1A000000)),
              ),
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              child: Column(
                children: [
                  const SizedBox(height: 40), // adjust value as needed
                  // Push content down
                  Image.asset(
                    'assets/qr-code.png',
                    width: 183,
                    height: 183,
                  ),
                  const SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      buildActionButton(
                        iconPath: 'assets/email.png',
                        label: 'Email',
                        backgroundColor: const Color(0xFF141414),
                        textColor: Colors.white,
                      ),
                      buildActionButton(
                        iconPath: 'assets/message.png',
                        label: 'Text',
                        backgroundColor: Colors.white,
                        textColor: const Color(0xFF141414),
                        border: true,
                      ),
                    ],
                  ),
                ],
              ),
            )

          ],
        ),
      ),
    );
  }


  Widget buildActionButton({
    required String iconPath,
    required String label,
    required Color backgroundColor,
    required Color textColor,
    bool border = false,
  }) {
    return Container(
      width: 132,
      height: 54,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: border
            ? Border.all(color: const Color(0x0D000000), width: 1)
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(iconPath, width: 22, height: 22),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
