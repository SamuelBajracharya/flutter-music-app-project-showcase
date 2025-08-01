import "package:flutter/material.dart";

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    child: const Icon(
                      Icons.music_note,
                      color: Color(0xFFFF8C42),
                      size: 34,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Settings",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontFamily: "Poppins",
                    ),
                  ),
                ],
              ),
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    width: 1,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.more_horiz,
                  color: Color.fromARGB(255, 255, 255, 255),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset(
                  'assets/images/Settings.png',
                  width: double.infinity,
                  height: 190,
                  fit: BoxFit.cover,
                ),
              ),

              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 18.0,
                    right: 18.0,

                    top: 25,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Enjoy All Benefits',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      SizedBox(
                        width: 240,
                        child: Text(
                          'Enjoy listening songs with better audio quality, without restrictions and without ads.',
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ),
                      SizedBox(height: 6),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/premium');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          minimumSize: const Size(120, 35),
                        ),
                        child: Text(
                          "Get Premium",
                          style: TextStyle(
                            color: Color(0xFFFF8C42),
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            height: 1,
            color: const Color.fromARGB(255, 50, 50, 50),
          ),
          const SizedBox(height: 20),
          SettingsCard(icon: Icons.backup_outlined, title: "Backup"),
          const SizedBox(height: 16),
          SettingsCard(
            icon: Icons.notifications_outlined,
            title: "Notifications",
          ),
          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.language_outlined,
                    color: const Color.fromARGB(255, 198, 198, 198),
                    size: 28,
                  ),
                  SizedBox(width: 16),
                  Text(
                    "Language",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "English(US)",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  SizedBox(width: 16),

                  Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.visibility_outlined,
                    color: const Color.fromARGB(255, 198, 198, 198),
                    size: 28,
                  ),
                  SizedBox(width: 16),
                  Text(
                    "Dark Mode",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
              Stack(
                alignment: Alignment.centerRight,
                children: [
                  Container(
                    width: 50,
                    height: 28,
                    decoration: BoxDecoration(
                      color: Color(0xFFFF8C42),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  Positioned(
                    right: 4,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          SettingsCard(icon: Icons.share_outlined, title: "Share App"),
          const SizedBox(height: 16),
          SettingsCard(icon: Icons.description_outlined, title: "Change Log"),
          const SizedBox(height: 16),
          SettingsCard(
            icon: Icons.privacy_tip_outlined,
            title: "Privacy Policy",
          ),
          const SizedBox(height: 16),
          SettingsCard(icon: Icons.help_outlined, title: "FAQ"),
          const SizedBox(height: 16),

          Row(
            children: [
              Icon(
                Icons.logout_outlined,
                color: const Color.fromARGB(255, 198, 198, 198),
                size: 28,
              ),
              SizedBox(width: 16),
              Text("Quit", style: TextStyle(color: Colors.white, fontSize: 18)),
            ],
          ),
        ],
      ),
    );
  }
}

class SettingsCard extends StatelessWidget {
  final IconData icon;
  final String title;
  const SettingsCard({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(
              icon,
              color: const Color.fromARGB(255, 198, 198, 198),
              size: 28,
            ),
            SizedBox(width: 16),
            Text(title, style: TextStyle(color: Colors.white, fontSize: 18)),
          ],
        ),
        Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
      ],
    );
  }
}
