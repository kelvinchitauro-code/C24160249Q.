import 'package:flutter/material.dart';

class IPhoneSE1 extends StatefulWidget {
  const IPhoneSE1({super.key});

  @override
  State<IPhoneSE1> createState() => _IPhoneSE1State();
}

class _IPhoneSE1State extends State<IPhoneSE1> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size; // responsive screen size

    return Scaffold(
      body: SafeArea(
        child: Container(
          width: size.width,
          height: size.height,
          color: const Color(0xFFFFFFFF),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.center, // 🔹 center horizontally
              children: [
                // 🔹 Top bar
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFD09696),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x40000000),
                        blurRadius: 4,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  width: double.infinity,
                  child: const Center(
                    child: Text(
                      "DOUBLE BURGER",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                // 🔹 Burger image
                Image.network(
                  "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/tfL0aJp3JR/89bpk3ib_expires_30_days.png",
                  width: size.width * 0.45,
                  height: size.width * 0.45,
                  fit: BoxFit.cover,
                ),

                const SizedBox(height: 30),

                // 🔹 Description
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    "Double Quarter Pounder with Cheese.",
                    style: TextStyle(color: Colors.black, fontSize: 20),
                    textAlign: TextAlign.center, // 🔹 center text
                  ),
                ),

                const SizedBox(height: 80),

                // 🔹 Continue button
                SizedBox(
                  width: size.width * 0.6, // responsive button width
                  height: 50,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF806565),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      // TODO: Add navigation / action
                      print("Continue tapped!");
                    },
                    icon: const Icon(Icons.arrow_forward, color: Colors.white),
                    label: const Text(
                      "Continue",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
