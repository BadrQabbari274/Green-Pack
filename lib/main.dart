import 'package:flutter/material.dart';
// --- Necessary imports for Firebase and QR (LOGIC RESTORED) ---
import 'dart:async'; // Required for StreamSubscription
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:qr_flutter/qr_flutter.dart'; // Required for QrImageView
import 'firebase_options.dart';

// Constant variable for the user ID used for testing/listening.
const String TEST_USER_ID = 'user123';

// Mock data for transaction history
final List<Map<String, String>> mockHistory = [];

// --- Main App Initialization (Firebase is kept) ---
void main() async {
  // Ensure Flutter is initialized before running Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with platform-specific options
  await Firebase.initializeApp(
    options:
        DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

// --- MyApp and Theme Setup ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Eco-Recycle App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Deep Green theme for professional look
        primarySwatch: Colors.green,
        visualDensity:
            VisualDensity.adaptivePlatformDensity,
        appBarTheme: AppBarTheme(
          color: Colors.green.shade700,
          elevation: 4,
          titleTextStyle: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: const IconThemeData(
            color: Colors.white,
          ),
        ),
        elevatedButtonTheme:
            ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.green.shade600,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 15,
                    ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(10),
                ),
              ),
            ),
        inputDecorationTheme:
            InputDecorationTheme(
              border: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.green.shade200,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.green.shade700,
                  width: 2.0,
                ),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
              fillColor: Colors.white,
              filled: true,
            ),
        scaffoldBackgroundColor:
            Colors.grey.shade50,
      ),

      initialRoute: '/',

      // Define routes
      routes: {
        '/': (context) => const WelcomePage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) =>
            const RegistrationPage(),
        '/home': (context) =>
            const DashboardPage(), // New Home: Transaction History
        '/qr_generator': (context) =>
            const QrGeneratorPage(),
        '/profile': (context) =>
            const ProfilePage(),
      },
    );
  }
}

// --- 1. Welcome Page ---
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            crossAxisAlignment:
                CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.eco,
                size: 100,
                color: Colors.green.shade700,
              ),
              const SizedBox(height: 20),
              Text(
                'Welcome to Eco-Recycle',
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(
                      fontWeight: FontWeight.bold,
                      color:
                          Colors.green.shade900,
                    ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Your journey towards sustainable recycling starts here.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 50),
              ElevatedButton(
                child: const Text('LOG IN'),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/login',
                  );
                },
              ),
              const SizedBox(height: 15),
              TextButton(
                child: Text(
                  'CREATE NEW ACCOUNT',
                  style: TextStyle(
                    color: Colors.green.shade700,
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/register',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 2. Login Page ---
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Log In'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.green.shade700,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            crossAxisAlignment:
                CrossAxisAlignment.stretch,
            children: [
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType:
                    TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                child: const Text('LOGIN'),
                onPressed: () {
                  // Successful login leads to the Dashboard (History)
                  Navigator.pushReplacementNamed(
                    context,
                    '/home',
                  );
                },
              ),
              const SizedBox(height: 15),
              TextButton(
                child: Text(
                  "Don't have an account? Sign Up",
                  style: TextStyle(
                    color: Colors.green.shade700,
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/register',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 3. Registration Page ---
class RegistrationPage extends StatelessWidget {
  const RegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register Account'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.green.shade700,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            crossAxisAlignment:
                CrossAxisAlignment.stretch,
            children: [
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 20),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType:
                    TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                child: const Text('REGISTER'),
                onPressed: () {
                  // Successful registration leads to the Dashboard (History)
                  Navigator.pushReplacementNamed(
                    context,
                    '/home',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 4. Dashboard (Transaction History) - The New Home Page ---
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recycling Dashboard'),
        automaticallyImplyLeading: false,
        actions: [
          // Icon to navigate to the QR Code Generator
          IconButton(
            icon: const Icon(
              Icons.qr_code_scanner,
              size: 28,
            ),
            tooltip: 'Generate New QR Code',
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/qr_generator',
              );
            },
          ),
          const SizedBox(width: 10),
          // Icon/Avatar to navigate to the Profile Page
          IconButton(
            icon: const Icon(
              Icons.account_circle,
              size: 28,
            ),
            tooltip: 'Profile',
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/profile',
              );
            },
          ),
          const SizedBox(width: 5),
        ],
      ),
      body: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              20,
              16,
              10,
            ),
            child: Text(
              'Your Recent Activity',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade800,
              ),
            ),
          ),
          Expanded(
            child: mockHistory.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,
                      children: [
                        Icon(
                          Icons.inbox_outlined,
                          size: 80,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'No previous transactions found.',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: mockHistory.length,
                    itemBuilder:
                        (context, index) {
                          final record =
                              mockHistory[index];
                          return TransactionCard(
                            record: record,
                          );
                        },
                  ),
          ),
        ],
      ),
      // Optional: Add a floating action button for quick QR access
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/qr_generator',
          );
        },
        backgroundColor: Colors.green.shade600,
        foregroundColor: Colors.white,
        tooltip: 'Quick QR',
        child: const Icon(
          Icons.qr_code_scanner_outlined,
        ),
      ),
    );
  }
}

// Custom Widget for a cleaner history card
class TransactionCard extends StatelessWidget {
  final Map<String, String> record;
  const TransactionCard({
    super.key,
    required this.record,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 16,
            ),
        leading: Icon(
          Icons.recycling,
          color: Colors.green.shade700,
          size: 30,
        ),
        title: Text(
          'Recycling Drop-off',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green.shade900,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              'Date: ${record['date']}',
              style: const TextStyle(
                fontSize: 14,
              ),
            ),
            Text(
              'Content: ${record['items']}',
              style: const TextStyle(
                fontSize: 14,
              ),
            ),
            Text(
              'Ref ID: ${record['code']}',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: Colors.lightGreen.shade100,
            borderRadius: BorderRadius.circular(
              20,
            ),
          ),
          child: Text(
            record['points']!,
            style: TextStyle(
              color: Colors.green.shade900,
              fontWeight: FontWeight.w900,
              fontSize: 16,
            ),
          ),
        ),
        onTap: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(
            SnackBar(
              content: Text(
                'Viewing details for transaction: ${record['code']}',
              ),
              duration: const Duration(
                seconds: 1,
              ),
            ),
          );
        },
      ),
    );
  }
}

// --- 5. QR Generator Page (Core Firebase Logic Restored) ---
class QrGeneratorPage extends StatefulWidget {
  const QrGeneratorPage({super.key});

  @override
  State<QrGeneratorPage> createState() =>
      _QrGeneratorPageState();
}

class _QrGeneratorPageState
    extends State<QrGeneratorPage> {
  // Holds the QR code data fetched from Firebase
  String? _qrData;

  // Firebase Realtime Database listener subscription
  // تم استرجاع هذا المتغير بالكامل لضمان الاتصال
  StreamSubscription<DatabaseEvent>?
  _subscription;

  @override
  void initState() {
    super.initState();
    // Start listening to Firebase data
    // تم استرجاع هذه الدالة لبدء الاستماع إلى الداتابيز
    _activateListener();
  }

  // Original function to listen to Firebase Realtime Database
  void _activateListener() {
    // Defines the database path: 'processes/user123'
    final dbRef = FirebaseDatabase.instance.ref(
      'processes/$TEST_USER_ID',
    );

    // Start listening for any changes at this path
    _subscription = dbRef.onValue.listen(
      (DatabaseEvent event) {
        // Update the UI with the new data from the snapshot
        setState(() {
          // يتم تحديث _qrData بالبيانات القادمة مباشرة من Firebase
          _qrData =
              event.snapshot.value as String?;
        });
      },
      onError: (error) {
        debugPrint(
          "Error listening to database: $error",
        );
        setState(() {
          _qrData = null;
        });
      },
    );
  }

  @override
  void dispose() {
    // Essential: Cancel the subscription when the widget is disposed
    // ضروري لإغلاق الاتصال ومنع تسرب الذاكرة
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'New Recycling QR Code',
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              if (_qrData == null)
                Column(
                  children: [
                    CircularProgressIndicator(
                      color:
                          Colors.green.shade700,
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'Awaiting transaction data from the system...',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    Text(
                      'Scan this code at the drop-off point:',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight:
                            FontWeight.bold,
                        color:
                            Colors.green.shade900,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 40),
                    // QrImageView Widget (RESTORED and connected to _qrData)
                    Container(
                      padding:
                          const EdgeInsets.all(
                            15,
                          ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(
                              20,
                            ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green
                                .withOpacity(0.5),
                            spreadRadius: 8,
                            blurRadius: 15,
                            offset: const Offset(
                              0,
                              5,
                            ),
                          ),
                        ],
                      ),
                      child: QrImageView(
                        data:
                            _qrData!, // Data from Firebase is used here
                        version: QrVersions.auto,
                        size: 280.0,
                        gapless: false,
                        //dataModuleSettings: QrDataModuleSettings(
                        //  color: QrDataModuleColor(Colors.green.shade900),
                        //),
                        eyeStyle: QrEyeStyle(
                          color: Colors
                              .green
                              .shade700,
                          eyeShape:
                              QrEyeShape.square,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                    Text(
                      'Transaction Data (for verification):',
                      style: TextStyle(
                        fontSize: 16,
                        color:
                            Colors.green.shade800,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      _qrData!,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        fontStyle:
                            FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 6. Profile Page ---
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.center,
          children: [
            // User Avatar
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.green
                        .withOpacity(0.2),
                    spreadRadius: 5,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 60,
                backgroundColor:
                    Colors.green.shade100,
                child: Icon(
                  Icons.person_pin,
                  size: 70,
                  color: Colors.green.shade700,
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'Ahmed Mohammed',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Member ID: $TEST_USER_ID',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),

            // Points and Status Card
            Card(
              elevation: 4,
              color: Colors.green.shade700,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(
                  20.0,
                ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceAround,
                  children: [
                    _buildPointItem(
                      'Current Points',
                      '1,850',
                      Icons.star,
                      Colors.yellow,
                    ),
                    _buildPointItem(
                      'Rank',
                      'Gold Tier',
                      Icons.workspace_premium,
                      Colors.white,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Detailed Information Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(
                  20.0,
                ),
                child: Column(
                  children: [
                    _buildProfileRow(
                      context,
                      'Email',
                      'ahmed.mohammed@example.com',
                      Icons.email,
                    ),
                    const Divider(height: 25),
                    _buildProfileRow(
                      context,
                      'Joined Since',
                      '2024-09-01',
                      Icons.calendar_today,
                    ),
                    const Divider(height: 25),
                    _buildProfileRow(
                      context,
                      'Location',
                      'Cairo, Egypt',
                      Icons.location_on,
                    ),
                    const Divider(height: 25),
                    _buildProfileRow(
                      context,
                      'Total Recycles',
                      '12 Operations',
                      Icons.history,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Action Buttons
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Settings saved successfully.',
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.settings),
              label: const Text(
                'Update Profile Settings',
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(
                  context,
                  '/',
                ); // Log out
              },
              child: Text(
                'Log Out',
                style: TextStyle(
                  color: Colors.red.shade600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPointItem(
    String title,
    String value,
    IconData icon,
    Color iconColor,
  ) {
    return Column(
      children: [
        Icon(icon, color: iconColor, size: 30),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileRow(
    BuildContext context,
    String title,
    String value,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 4.0,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.green.shade700,
            size: 24,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: Color.fromARGB(
                255,
                99,
                98,
                98,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
