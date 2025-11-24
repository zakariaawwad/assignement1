import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InternetSpeedPage(),
    );
  }
}

class InternetSpeedPage extends StatefulWidget {
  @override
  _InternetSpeedPageState createState() => _InternetSpeedPageState();
}

class _InternetSpeedPageState extends State<InternetSpeedPage> {
  final TextEditingController deviceController = TextEditingController();

  String selectedUsage = "Browsing";
  int recommendedSpeed = 0;
  String packageDetails = "";

  final Map<String, int> usageSpeeds = {
    "Browsing": 1,
    "Streaming": 20,
    "Gaming": 10,
  };

  final int routerPrice = 20;

  int calculateSpeed(int devices, String usage) {
    int baseSpeed = usageSpeeds[usage] ?? 1;
    return baseSpeed * devices;
  }

  String generatePackage(int speed) {
    int monthlyPrice = speed * 2;
    int first3Months = monthlyPrice * 3;

    return "Speed: $speed Mbps\n"
        "Router Price: \$${routerPrice}\n"
        "Monthly Price: \$${monthlyPrice}\n"
        "First 3 Months: \$${first3Months}\n"
        "Installation: Free";
  }

  void handleCalculate() {
    int devices = int.tryParse(deviceController.text) ?? 1;
    int speed = calculateSpeed(devices, selectedUsage);
    String package = generatePackage(speed);

    setState(() {
      recommendedSpeed = speed;
      packageDetails = package;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Internet Speed Calculator"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset("assets/logo.png"),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Number of Devices",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: deviceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Enter number",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),

            const Text(
              "Type of Usage",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            DropdownButtonFormField<String>(
              value: selectedUsage,
              items: usageSpeeds.keys
                  .map(
                    (type) => DropdownMenuItem(value: type, child: Text(type)),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedUsage = value;
                  });
                }
              },

              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: handleCalculate,
              child: const Text("Calculate", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 30),

            if (recommendedSpeed > 0) ...[
              const Text(
                "Recommended Package:",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                "$recommendedSpeed Mbps",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(packageDetails, style: const TextStyle(fontSize: 16)),
            ],
          ],
        ),
      ),
    );
  }
}
