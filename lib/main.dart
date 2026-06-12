import 'package:flutter/material.dart';

List<Map<String, String>> allRequests = [];
List<Map<String, String>> acceptedRequests = [];
List<Map<String, String>> completedRequests = [];

String assignedMechanicName = "";
String assignedMechanicPhone = "";
String assignedMechanicSpecialty = "";
String assignedMechanicLocation = "";
String mechanicEta = "12 mins";
void main() {
  runApp(const NexaApp());
}

class NexaApp extends StatelessWidget {
  const NexaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),

          BottomNavigationBarItem(icon: Icon(Icons.build), label: 'Services'),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          const SizedBox(height: 30),

          // Greeting
          const Text(
            'Good Evening 👋',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),

          const SizedBox(height: 8),

          const Text(
            'Need roadside help today?',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 30),

          // App Title
          const Center(
            child: Text(
              "Nexa",
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Subtitle
          const Center(
            child: Text(
              "Fast roadside assistance when you need it most.",
              textAlign: TextAlign.center,

              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ),

          const SizedBox(height: 40),

          // Main Button
          SizedBox(
            width: double.infinity,
            height: 55,

            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (context) => const RequestScreen(),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),

              child: const Text(
                'Request a Mechanic',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            height: 55,

            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MechanicRegistrationScreen(),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),

              child: const Text(
                'Register as Mechanic',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            height: 55,

            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MechanicDashboard(),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),

              child: const Text(
                'Mechanic Dashboard',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),

          const SizedBox(height: 40),

          // Section Title
          const Text(
            "Available Services",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          // Emergency Card
          Container(
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.blue, Colors.lightBlueAccent],
              ),

              borderRadius: BorderRadius.circular(20),

              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),

            child: Row(
              children: [
                const Icon(Icons.car_repair, size: 40, color: Colors.white),

                const SizedBox(width: 20),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: const [
                      Text(
                        "Emergency Assistance",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        "Connect with nearby mechanics instantly.",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Battery Card
          serviceCard(
            title: "Battery Assistance",
            subtitle: "Dead battery? Get quick roadside support.",
            icon: Icons.battery_charging_full,
            color: Colors.orange,
          ),

          const SizedBox(height: 20),

          // Tire Card
          serviceCard(
            title: "Tire Repair",
            subtitle: "Flat tire? Get help immediately.",
            icon: Icons.tire_repair,
            color: Colors.green,
          ),

          const SizedBox(height: 20),

          // Fuel Card
          serviceCard(
            title: "Fuel Delivery",
            subtitle: "Out of fuel? We’ll deliver fuel to you.",
            icon: Icons.local_gas_station,
            color: Colors.purple,
          ),

          const SizedBox(height: 20),

          // Towing Card
          serviceCard(
            title: "Towing Service",
            subtitle: "Get vehicle towing assistance anytime.",
            icon: Icons.local_shipping,
            color: Colors.red,
          ),

          const SizedBox(height: 30),

          // Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),

            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(14),
            ),

            child: const TextField(
              decoration: InputDecoration(
                icon: Icon(Icons.search),
                hintText: 'Search mechanic services...',
                border: InputBorder.none,
              ),
            ),
          ),

          const SizedBox(height: 30),

          // Nearby Mechanics Title
          const Text(
            "Nearby Mechanics",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          // Mechanic Card
          Container(
            padding: const EdgeInsets.all(18),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),

              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),

            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.blue.shade100,

                  child: const Icon(Icons.person, size: 35, color: Colors.blue),
                ),

                const SizedBox(width: 18),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: const [
                      Text(
                        "John Mechanic",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 6),

                      Text(
                        "Engine Specialist",
                        style: TextStyle(color: Colors.grey),
                      ),

                      SizedBox(height: 10),

                      Row(
                        children: [
                          Icon(Icons.circle, color: Colors.green, size: 12),

                          SizedBox(width: 6),

                          Text(
                            "Online",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // ETA
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: const Column(
                    children: [
                      Text(
                        "12",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text("mins", style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // Location Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(24),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.red, size: 30),

                    SizedBox(width: 10),

                    Text(
                      'Current Location',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                const Text(
                  'Riverside, Choma',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    onPressed: () {},

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    child: const Text(
                      'Find Nearby Mechanics',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // Reusable Service Card
  Widget serviceCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),

        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),

      child: Row(
        children: [
          Icon(icon, size: 40, color: color),

          const SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(subtitle, style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RequestScreen extends StatefulWidget {
  const RequestScreen({super.key});

  @override
  State<RequestScreen> createState() => _RequestScreenState();
}

class _RequestScreenState extends State<RequestScreen> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController problemController = TextEditingController();

  final TextEditingController locationController = TextEditingController();

  final TextEditingController phoneController = TextEditingController();

  List<Map<String, String>> requests = [];

  void submitRequest() {
    setState(() {
      allRequests.add({
        'name': nameController.text,
        'problem': problemController.text,
        'location': locationController.text,
        'phone': phoneController.text,
      });

      nameController.clear();
      problemController.clear();
      locationController.clear();
      phoneController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Request submitted successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Request Help')),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          const SizedBox(height: 20),

          const Text(
            'Request a Mechanic',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          const Text(
            'Fill in the details below.',
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),

          const SizedBox(height: 30),

          // Name
          TextField(
            controller: nameController,

            decoration: InputDecoration(
              labelText: 'Full Name',

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Problem
          TextField(
            controller: problemController,

            decoration: InputDecoration(
              labelText: 'Problem Type',
              hintText: 'Battery, Tire, Engine...',

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Location
          TextField(
            controller: locationController,

            decoration: InputDecoration(
              labelText: 'Your Location',

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Phone
          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,

            decoration: InputDecoration(
              labelText: 'Phone Number',

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),

          const SizedBox(height: 40),

          // Submit Button
          SizedBox(
            width: double.infinity,
            height: 60,

            child: ElevatedButton(
              onPressed: submitRequest,

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),

              child: const Text(
                'Submit Request',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),

          const SizedBox(height: 40),

          // Submitted Info
          const SizedBox(height: 30),

          const Text(
            'Active Requests',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 40),

          const Text(
            'Completed Jobs',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          ...completedRequests.map((request) {
            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    request['problem'] ?? '',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text('👤 ${request['name']}'),
                  Text('📍 ${request['location']}'),

                  const SizedBox(height: 12),

                  const Text(
                    '✅ Service Completed',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 20),

          ...allRequests.map((request) {
            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    request['problem'] ?? '',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text('👤 ${request['name']}'),

                  Text('📍 ${request['location']}'),

                  Text('📞 ${request['phone']}'),

                  const SizedBox(height: 12),

                  acceptedRequests.isNotEmpty
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '🟢 Mechanic Assigned',
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              '🔧 $assignedMechanicName',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),

                            const Text('⭐ 4.8 Rating'),

                            Text('⏱ ETA: $mechanicEta'),

                            Text('📞 $assignedMechanicPhone'),
                          ],
                        )
                      : const Text(
                          '⏳ Waiting for mechanic...',
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class MechanicRegistrationScreen extends StatefulWidget {
  const MechanicRegistrationScreen({super.key});

  @override
  State<MechanicRegistrationScreen> createState() =>
      _MechanicRegistrationScreenState();
}

class _MechanicRegistrationScreenState
    extends State<MechanicRegistrationScreen> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController phoneController = TextEditingController();

  final TextEditingController specialtyController = TextEditingController();

  final TextEditingController locationController = TextEditingController();

  void saveMechanic() {
    assignedMechanicName = nameController.text;
    assignedMechanicPhone = phoneController.text;
    assignedMechanicSpecialty = specialtyController.text;
    assignedMechanicLocation = locationController.text;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Mechanic Profile Saved')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mechanic Registration')),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: 'Full Name'),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: phoneController,
            decoration: const InputDecoration(labelText: 'Phone Number'),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: specialtyController,
            decoration: const InputDecoration(labelText: 'Specialty'),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: locationController,
            decoration: const InputDecoration(labelText: 'Location'),
          ),

          const SizedBox(height: 30),

          ElevatedButton(
            onPressed: saveMechanic,
            child: const Text('Save Profile'),
          ),
        ],
      ),
    );
  }
}

class MechanicDashboard extends StatefulWidget {
  const MechanicDashboard({super.key});

  @override
  State<MechanicDashboard> createState() => _MechanicDashboardState();
}

class _MechanicDashboardState extends State<MechanicDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mechanic Dashboard')),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [
          const Text(
            'New Requests',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          ...allRequests.map((request) {
            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    request['problem'] ?? '',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text('👤 ${request['name']}'),
                  Text('📍 ${request['location']}'),
                  Text('📞 ${request['phone']}'),

                  const SizedBox(height: 20),

                  completedRequests.contains(request)
                      ? const Text(
                          '✅ Job Completed',
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        )
                      : acceptedRequests.contains(request)
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '🟢 Job Accepted',
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(height: 10),

                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  completedRequests.add(request);
                                  allRequests.remove(request);
                                });

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Job Completed'),
                                  ),
                                );
                              },

                              child: const Text('Complete Job'),
                            ),
                          ],
                        )
                      : ElevatedButton(
                          onPressed: () {
                            setState(() {
                              acceptedRequests.add(request);
                            });

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Request Accepted')),
                            );
                          },

                          child: const Text('Accept Request'),
                        ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
